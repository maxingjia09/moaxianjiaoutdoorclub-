package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Payments;
import generator.service.PaymentsService;
import generator.mapper.PaymentsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【payments(支付记录表)】的数据库操作Service实现
* @createDate 2026-05-01 21:32:18
*/
@Service
public class PaymentsServiceImpl extends ServiceImpl<PaymentsMapper, Payments>
    implements PaymentsService{

}




