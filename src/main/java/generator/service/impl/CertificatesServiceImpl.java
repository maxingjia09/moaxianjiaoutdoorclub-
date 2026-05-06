package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Certificates;
import com.outdoorclub.service.impl.CertificatesService;
import generator.mapper.CertificatesMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【certificates(证书表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class CertificatesServiceImpl extends ServiceImpl<CertificatesMapper, Certificates>
    implements CertificatesService{

}




