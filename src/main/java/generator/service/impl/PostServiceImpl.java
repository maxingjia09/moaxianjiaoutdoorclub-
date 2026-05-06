package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Post;
import com.outdoorclub.service.impl.PostService;
import com.outdoorclub.mapper.PostMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【post(帖子)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class PostServiceImpl extends ServiceImpl<PostMapper, Post>
    implements PostService{

}




