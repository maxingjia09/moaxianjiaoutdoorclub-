package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.model.entity.Payments;
import com.outdoorclub.service.PaymentsService;
import com.outdoorclub.mapper.PaymentsMapper;
import org.springframework.stereotype.Service;

/**
* @author DELL
* @description 针对表【payments(支付记录表)】的数据库操作Service实现
* @createDate 2026-05-01 17:48:15
*/
@Service
public class PaymentsServiceImpl extends ServiceImpl<PaymentsMapper, Payments>
    implements PaymentsService{

}




