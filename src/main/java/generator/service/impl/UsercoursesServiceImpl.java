package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Usercourses;
import com.outdoorclub.service.impl.UsercoursesService;
import generator.mapper.UsercoursesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【usercourses(用户课程记录表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class UsercoursesServiceImpl extends ServiceImpl<UsercoursesMapper, Usercourses>
    implements UsercoursesService{

}




