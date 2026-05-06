package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Activities;
import com.outdoorclub.service.impl.ActivitiesService;
import generator.mapper.ActivitiesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【activities(活动表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class ActivitiesServiceImpl extends ServiceImpl<ActivitiesMapper, Activities>
    implements ActivitiesService{

}




