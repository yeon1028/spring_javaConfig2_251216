package com.koreait.www.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.koreait.www.domain.BoardFileDTO;
import com.koreait.www.domain.BoardVO;
import com.koreait.www.domain.FileVO;
import com.koreait.www.domain.PagingVO;
import com.koreait.www.handler.FileHandler;
import com.koreait.www.handler.FileRemoveHandler;
import com.koreait.www.handler.PagingHandler;
import com.koreait.www.service.BoardService;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RequiredArgsConstructor
@RequestMapping("/board/*")
@Slf4j
@Controller
public class BoardController {

	// 생성자 주입
	private final BoardService bsv;
	private final FileHandler fh;
	
	// 들어올 때: /board/register => 나갈 때: /board/register.jsp
	// 이런식으로 들어오는 경로(요청 경로)와 jsp의 경로가 일치하면 void로 작성 가능	
	@GetMapping("/register")
	public void register() {}
	
	// 첨부파일 추가 => multipart/form-data => MultipartFile
	// multiple => 파일이 여러개 가능 => MultipartFile[]
	@PostMapping("/insert")
	public String insert(BoardVO board, MultipartFile[] files) {
		
		List<FileVO> flist = null;
		// files에 값이 있다면 flist를 생성
		if(files[0].getSize() > 0) {
			// 파일에 내용이 있다면
			// MultipartFile[] => DB에 들어갈 저장값을 생성 => FileVO의 List로 생성
			// 실제 파일을 실제 저장 => fileHandler
			flist = fh.uploadFile(files);
			log.info(">>> flist >> {}", flist);
		}
		
		BoardFileDTO bfdto = new BoardFileDTO(board, flist);
		int isOk = bsv.insert(bfdto);
		
//		int isOk = bsv.insert(board);
		log.info(">>> insert isOk >> {}", (isOk > 0)? "ok" : "fail");
		return "redirect:/board/list";
	}
	
	@GetMapping("/list")
	public String list(Model model, PagingVO pgvo) {
		log.info(">>> pagingVO >> {}",pgvo);
		List<BoardVO> list = bsv.getList(pgvo);
		int totalCount = bsv.getTotalCount(pgvo);
		PagingHandler ph = new PagingHandler(totalCount, pgvo);
		log.info(">>> ph >> {}", ph);
		model.addAttribute("list", list);
		model.addAttribute("ph", ph);		
		return "/board/list";
	}
	
	@GetMapping({"/detail", "/modify"})
	public void detail(Model model, 
			@RequestParam("bno") long bno, HttpServletRequest request) {
		String path = request.getServletPath();
		if(path.equals("/board/detail")) {
			// readCountUp(조회수) +1
			int isOk = bsv.readCountUp(bno); 
		}
		BoardFileDTO boardFileDTO = bsv.getDetail(bno);
		model.addAttribute("boardFileDTO", boardFileDTO);
	}
	
	@PostMapping("/update")
	public String update(BoardVO board, RedirectAttributes re,
			@RequestParam(value = "files", required = false) MultipartFile[] files) {
		List<FileVO> flist = null;
		
		if(files[0].getSize() > 0) {
			// 첨부파일이 있는 경우
			flist = fh.uploadFile(files);
		}
		
		int isOk = bsv.update(new BoardFileDTO(board, flist));
		
		// RedirectAttributes 사용하기
		re.addAttribute("bno", board.getBno());
		return "redirect:/board/detail";
		
//		return "redirect:/board/detail?bno="+board.getBno();
	}
	
	@GetMapping("delete")
	public String delete(@RequestParam("bno") long bno) {
		int isOk = bsv.delete(bno);
		return "redirect:/board/list";
	}
	
	@ResponseBody
	@DeleteMapping("/file/{uuid}")
	public String fileDelete(@PathVariable("uuid") String uuid) {
		
		// 폴더에 있는 파일도 삭제
//		FileRemoveHandler fr = new FileRemoveHandler();
//		FileVO fvo = bsv.getFile(uuid); 
//		fr.removeFile(fvo);
		
		// 스케줄러 사용하여 파일 삭제해보기
		/* 스케줄러 : 사용자가 원하는 시간에 원하는 기능을 수행하게 하는 기능
		 	- 필요 라이브러리 :: quartz 2.3.2 / quartz-jobs 2.3.2 */
		
		// uuid 보내서 DB의 파일 삭제
		int isOk = bsv.removeFile(uuid);
		
		return isOk > 0 ? "1" : "0";
	}
	
}
