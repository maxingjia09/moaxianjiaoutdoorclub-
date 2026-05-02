package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Clubs;
import generator.service.ClubsService;
import generator.mapper.ClubsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【clubs(俱乐部表)】的数据库操作Service实现
* @createDate 2026-05-01 21:32:18
*/
@Service
public class ClubsServiceImpl extends ServiceImpl<ClubsMapper, Clubs>
    implements ClubsService{

}




