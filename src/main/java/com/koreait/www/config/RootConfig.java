package com.koreait.www.config;

import javax.sql.DataSource;

import org.apache.ibatis.session.SqlSessionFactory;
import org.mybatis.spring.SqlSessionFactoryBean;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.support.PropertySourcesPlaceholderConfigurer;
import org.springframework.jdbc.datasource.DataSourceTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

@ComponentScan(basePackages = 
{"com.koreait.www.service",
 "com.koreait.www.handler", "com.koreait.www.security"})
@MapperScan(basePackages = {"com.koreait.www.repository"})
@EnableTransactionManagement
@PropertySource("classpath:database.properties")
@Configuration
public class RootConfig {
	
	@Autowired
	ApplicationContext applicationContext;
	
	// @Value: properties 파일의 값을 주입
	@Value("${db.driverClassName}")
	private String driverClassName;
	
	@Value("${db.url}")
	private String url;
	
	@Value("${db.username}")
	private String username;
	
	@Value("${db.password}")
	private String password;
	
	// value 어노테이션을 사용하여 파일을 읽을 수 있도록 지원하는 Bean 설정
	@Bean
	public static PropertySourcesPlaceholderConfigurer propertySourcesPlaceholderConfigurer () {
		return new PropertySourcesPlaceholderConfigurer();
	}
	
	@Bean
	public DataSource dataSource() {
		// jdbcDriver, url, username, password
		HikariConfig hikariConfig = new HikariConfig();
		
		// 필수 사항
		hikariConfig.setDriverClassName(driverClassName);
		hikariConfig.setJdbcUrl(url);
		hikariConfig.setUsername(username);
		hikariConfig.setPassword(password);
		
		// - - 여기서부터는 hikari 추가 설정 사항 - -
		// 최대 커넥션 개수
		hikariConfig.setMaximumPoolSize(5);
		
		// 최소 유효 커넥션 개수(max와 같은 개수로 설정)
		hikariConfig.setMinimumIdle(5);
		hikariConfig.setConnectionInitSql("SELECT now()");
		hikariConfig.setPoolName("springHikariCP");
		
		// - - 여기서부터는 추가 설정 - -
		// cachePrepStmts : cache 사용여부 설정
		hikariConfig.addDataSourceProperty("dataSource.cachePrepStmts", "true");
		// prepStmtsCacheSize : mysql 드라이버가 한 연결 당 cache에 대한 size를 얼마나 줄건지 -> 기본 250~500 권장
		hikariConfig.addDataSourceProperty("dataSource.prepStmtsCacheSize", "250");
		// prepStmtsCacheSqlLimit : 커넥션 당 캐싱할 prepStmts의 개수를 지정하는 옵션 -> true라고 지정하면 default :: 256
		hikariConfig.addDataSourceProperty("dataSource.prepStmtsCacheSqlLimit", "true");
		// mysql 서버에서 최신 이슈가 있으면 그거에 대한 지원을 받을 것인지 설정
		hikariConfig.addDataSourceProperty("dataSource.useServerPrepStmts", "true");
		
		HikariDataSource hikariDataSource = new HikariDataSource(hikariConfig);
		
		return hikariDataSource;
	}
	
	@Bean
	public SqlSessionFactory sqlSessionFactory() throws Exception {
		SqlSessionFactoryBean sqlSessionFactoryBean = new SqlSessionFactoryBean();
		sqlSessionFactoryBean.setDataSource(dataSource());
		sqlSessionFactoryBean.setMapperLocations(
				applicationContext.getResources("classpath:mappers/**/*.xml"));
		// mybatisConfig.xml => 추가옵션 설정 가능
		sqlSessionFactoryBean.setConfigLocation(
				applicationContext.getResource("classpath:mybatisConfig.xml"));
		
		return sqlSessionFactoryBean.getObject();
	}
	
	@Bean
	public DataSourceTransactionManager transactionManager() {
		return new DataSourceTransactionManager(dataSource());
	}
	
}
