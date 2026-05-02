package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Reviews;
import generator.service.ReviewsService;
import generator.mapper.ReviewsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【reviews(评价表)】的数据库操作Service实现
* @createDate 2026-05-01 21:32:18
*/
@Service
public class ReviewsServiceImpl extends ServiceImpl<ReviewsMapper, Reviews>
    implements ReviewsService{

}




