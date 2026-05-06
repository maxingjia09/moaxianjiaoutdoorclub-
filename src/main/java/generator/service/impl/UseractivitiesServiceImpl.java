package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Useractivities;
import com.outdoorclub.service.impl.UseractivitiesService;
import generator.mapper.UseractivitiesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【useractivities(用户活动记录表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class UseractivitiesServiceImpl extends ServiceImpl<UseractivitiesMapper, Useractivities>
    implements UseractivitiesService{

}




