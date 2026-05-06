package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Clubs;
import com.outdoorclub.service.impl.ClubsService;
import generator.mapper.ClubsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【clubs(俱乐部表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class ClubsServiceImpl extends ServiceImpl<ClubsMapper, Clubs>
    implements ClubsService{

}




