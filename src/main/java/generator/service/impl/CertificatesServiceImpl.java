package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Certificates;
import generator.service.CertificatesService;
import generator.mapper.CertificatesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【certificates(证书表)】的数据库操作Service实现
* @createDate 2026-05-01 21:32:18
*/
@Service
public class CertificatesServiceImpl extends ServiceImpl<CertificatesMapper, Certificates>
    implements CertificatesService{

}




