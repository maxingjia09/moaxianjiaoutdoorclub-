package generator.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import generator.domain.Payments;
import com.outdoorclub.service.impl.PaymentsService;
import generator.mapper.PaymentsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【payments(支付记录表)】的数据库操作Service实现
* @createDate 2026-05-06 10:49:15
*/
@Service
public class PaymentsServiceImpl extends ServiceImpl<PaymentsMapper, Payments>
    implements PaymentsService{

}




