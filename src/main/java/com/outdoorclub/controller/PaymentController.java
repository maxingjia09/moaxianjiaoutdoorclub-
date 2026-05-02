package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Payments;
import com.outdoorclub.service.PaymentsService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 支付记录控制器
 */
@RestController
@RequestMapping("/payment")
public class PaymentController {

    @Resource
    private PaymentsService paymentsService;

    /**
     * 获取所有支付记录列表
     */
    @GetMapping("/list")
    public List<Payments> getAllPayments() {
        return paymentsService.list();
    }

    /**
     * 根据用户ID获取支付记录列表
     */
    @GetMapping("/list/user/{userId}")
    public List<Payments> getPaymentsByUserId(@PathVariable Long userId) {
        QueryWrapper<Payments> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userid", userId);
        return paymentsService.list(queryWrapper);
    }

    /**
     * 根据订单类型获取支付记录
     */
    @GetMapping("/list/type/{orderType}")
    public List<Payments> getPaymentsByOrderType(@PathVariable String orderType) {
        QueryWrapper<Payments> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("ordertype", orderType);
        return paymentsService.list(queryWrapper);
    }

    /**
     * 根据支付状态获取支付记录
     */
    @GetMapping("/list/status/{status}")
    public List<Payments> getPaymentsByStatus(@PathVariable String status) {
        QueryWrapper<Payments> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("status", status);
        return paymentsService.list(queryWrapper);
    }

    /**
     * 根据ID获取支付记录详情
     */
    @GetMapping("/detail/{id}")
    public Payments getPaymentById(@PathVariable Integer id) {
        return paymentsService.getById(id);
    }

    /**
     * 根据交易流水号查询支付记录
     */
    @GetMapping("/detail/transaction/{transactionId}")
    public Payments getPaymentByTransactionId(@PathVariable String transactionId) {
        QueryWrapper<Payments> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("transactionid", transactionId);
        return paymentsService.getOne(queryWrapper);
    }

    /**
     * 创建支付记录
     */
    @PostMapping("/add")
    public boolean createPayment(@RequestBody Payments payments) {
        return paymentsService.save(payments);
    }

    /**
     * 更新支付记录
     */
    @PutMapping("/update/{id}")
    public boolean updatePayment(@PathVariable Integer id, @RequestBody Payments payments) {
        payments.setId(id);
        return paymentsService.updateById(payments);
    }

    /**
     * 删除支付记录
     */
    @DeleteMapping("/delete/{id}")
    public boolean deletePayment(@PathVariable Integer id) {
        return paymentsService.removeById(id);
    }

    /**
     * 批量删除支付记录
     */
    @DeleteMapping("/delete/batch")
    public boolean deletePayments(@RequestBody List<Integer> ids) {
        return paymentsService.removeByIds(ids);
    }
}
