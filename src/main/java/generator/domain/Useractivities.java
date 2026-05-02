package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.math.BigDecimal;
import java.util.Date;
import lombok.Data;

/**
 * 用户活动记录表
 * @TableName useractivities
 */
@TableName(value ="useractivities")
@Data
public class Useractivities {
    /**
     * 记录ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 用户ID
     */
    private Long userid;

    /**
     * 活动ID
     */
    private Integer activityid;

    /**
     * 俱乐部ID
     */
    private Integer clubid;

    /**
     * 状态
     */
    private Object status;

    /**
     * 报名日期
     */
    private Date registrationdate;

    /**
     * 活动日期
     */
    private Date activitydate;

    /**
     * 报名表单数据（JSON）
     */
    private Object formdata;

    /**
     * 支付状态
     */
    private Object paymentstatus;

    /**
     * 支付金额
     */
    private BigDecimal paymentamount;

    /**
     * 支付时间
     */
    private Date paymenttime;

    /**
     * 创建时间
     */
    private Date createtime;

    /**
     * 更新时间
     */
    private Date updatetime;

    @Override
    public boolean equals(Object that) {
        if (this == that) {
            return true;
        }
        if (that == null) {
            return false;
        }
        if (getClass() != that.getClass()) {
            return false;
        }
        Useractivities other = (Useractivities) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getUserid() == null ? other.getUserid() == null : this.getUserid().equals(other.getUserid()))
            && (this.getActivityid() == null ? other.getActivityid() == null : this.getActivityid().equals(other.getActivityid()))
            && (this.getClubid() == null ? other.getClubid() == null : this.getClubid().equals(other.getClubid()))
            && (this.getStatus() == null ? other.getStatus() == null : this.getStatus().equals(other.getStatus()))
            && (this.getRegistrationdate() == null ? other.getRegistrationdate() == null : this.getRegistrationdate().equals(other.getRegistrationdate()))
            && (this.getActivitydate() == null ? other.getActivitydate() == null : this.getActivitydate().equals(other.getActivitydate()))
            && (this.getFormdata() == null ? other.getFormdata() == null : this.getFormdata().equals(other.getFormdata()))
            && (this.getPaymentstatus() == null ? other.getPaymentstatus() == null : this.getPaymentstatus().equals(other.getPaymentstatus()))
            && (this.getPaymentamount() == null ? other.getPaymentamount() == null : this.getPaymentamount().equals(other.getPaymentamount()))
            && (this.getPaymenttime() == null ? other.getPaymenttime() == null : this.getPaymenttime().equals(other.getPaymenttime()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()))
            && (this.getUpdatetime() == null ? other.getUpdatetime() == null : this.getUpdatetime().equals(other.getUpdatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getUserid() == null) ? 0 : getUserid().hashCode());
        result = prime * result + ((getActivityid() == null) ? 0 : getActivityid().hashCode());
        result = prime * result + ((getClubid() == null) ? 0 : getClubid().hashCode());
        result = prime * result + ((getStatus() == null) ? 0 : getStatus().hashCode());
        result = prime * result + ((getRegistrationdate() == null) ? 0 : getRegistrationdate().hashCode());
        result = prime * result + ((getActivitydate() == null) ? 0 : getActivitydate().hashCode());
        result = prime * result + ((getFormdata() == null) ? 0 : getFormdata().hashCode());
        result = prime * result + ((getPaymentstatus() == null) ? 0 : getPaymentstatus().hashCode());
        result = prime * result + ((getPaymentamount() == null) ? 0 : getPaymentamount().hashCode());
        result = prime * result + ((getPaymenttime() == null) ? 0 : getPaymenttime().hashCode());
        result = prime * result + ((getCreatetime() == null) ? 0 : getCreatetime().hashCode());
        result = prime * result + ((getUpdatetime() == null) ? 0 : getUpdatetime().hashCode());
        return result;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", id=").append(id);
        sb.append(", userid=").append(userid);
        sb.append(", activityid=").append(activityid);
        sb.append(", clubid=").append(clubid);
        sb.append(", status=").append(status);
        sb.append(", registrationdate=").append(registrationdate);
        sb.append(", activitydate=").append(activitydate);
        sb.append(", formdata=").append(formdata);
        sb.append(", paymentstatus=").append(paymentstatus);
        sb.append(", paymentamount=").append(paymentamount);
        sb.append(", paymenttime=").append(paymenttime);
        sb.append(", createtime=").append(createtime);
        sb.append(", updatetime=").append(updatetime);
        sb.append("]");
        return sb.toString();
    }
}