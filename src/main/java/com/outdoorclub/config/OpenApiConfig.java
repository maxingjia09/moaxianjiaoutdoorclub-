package com.outdoorclub.config;

import com.outdoorclub.model.dto.UserLoginRequest;
import com.outdoorclub.model.dto.UserRegisterRequest;
import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.ExternalDocumentation;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import io.swagger.v3.oas.models.media.Content;
import io.swagger.v3.oas.models.media.MediaType;
import io.swagger.v3.oas.models.media.Schema;
import io.swagger.v3.oas.models.parameters.RequestBody;
import org.springdoc.core.GroupedOpenApi;
import org.springdoc.core.customizers.OperationCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.HashMap;
import java.util.Map;

/**
 * OpenAPI 配置类
 */
@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI springShopOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("户外俱乐部API文档")
                        .description("户外俱乐部后端接口文档")
                        .version("v1.0.0")
                        .contact(new Contact()
                                .name("户外俱乐部")
                                .url("https://outdoorclub.com")
                                .email("contact@outdoorclub.com"))
                        .license(new License()
                                .name("Apache 2.0")
                                .url("https://www.apache.org/licenses/LICENSE-2.0")))
                .externalDocs(new ExternalDocumentation()
                        .description("户外俱乐部项目文档")
                        .url("https://outdoorclub.com/docs"))
                .components(new Components()
                        .addSchemas("UserLoginRequest", createLoginSchema())
                        .addSchemas("UserRegisterRequest", createRegisterSchema()));
    }

    private Schema<?> createLoginSchema() {
        Schema<?> schema = new Schema<>();
        schema.setType("object");
        schema.setDescription("用户登录请求");
        
        Map<String, Schema> properties = new HashMap<>();
        
        Schema<?> emailSchema = new Schema<>();
        emailSchema.setType("string");
        emailSchema.setDescription("邮箱/账号");
        emailSchema.setExample("test@qq.com");
        properties.put("email", emailSchema);
        
        Schema<?> passwordSchema = new Schema<>();
        passwordSchema.setType("string");
        passwordSchema.setDescription("密码");
        passwordSchema.setExample("123456");
        properties.put("password", passwordSchema);
        
        schema.setProperties(properties);
        return schema;
    }

    private Schema<?> createRegisterSchema() {
        Schema<?> schema = new Schema<>();
        schema.setType("object");
        schema.setDescription("用户注册请求");
        
        Map<String, Schema> properties = new HashMap<>();
        
        Schema<?> emailSchema = new Schema<>();
        emailSchema.setType("string");
        emailSchema.setDescription("邮箱/账号");
        emailSchema.setExample("test@qq.com");
        properties.put("email", emailSchema);
        
        Schema<?> passwordSchema = new Schema<>();
        passwordSchema.setType("string");
        passwordSchema.setDescription("密码");
        passwordSchema.setExample("123456");
        properties.put("password", passwordSchema);
        
        schema.setProperties(properties);
        return schema;
    }

    @Bean
    public GroupedOpenApi publicApi() {
        return GroupedOpenApi.builder()
                .group("public")
                .pathsToMatch("/**")
                .build();
    }
}
