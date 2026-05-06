package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Clubroutes;
import com.outdoorclub.service.impl.ClubroutesService;
import generator.mapper.ClubroutesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【clubroutes(俱乐部路线表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class ClubroutesServiceImpl extends ServiceImpl<ClubroutesMapper, Clubroutes>
    implements ClubroutesService{

}




