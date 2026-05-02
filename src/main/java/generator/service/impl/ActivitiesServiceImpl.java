package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Activities;
import generator.service.ActivitiesService;
import generator.mapper.ActivitiesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【activities(活动表)】的数据库操作Service实现
* @createDate 2026-05-01 21:32:18
*/
@Service
public class ActivitiesServiceImpl extends ServiceImpl<ActivitiesMapper, Activities>
    implements ActivitiesService{

}




