package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.math.BigDecimal;
import java.util.Date;
import lombok.Data;

/**
 * 用户课程记录表
 * @TableName usercourses
 */
@TableName(value ="usercourses")
@Data
public class Usercourses {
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
     * 课程ID
     */
    private Integer courseid;

    /**
     * 状态
     */
    private Object status;

    /**
     * 报名日期
     */
    private Date registrationdate;

    /**
     * 开始日期
     */
    private Date startdate;

    /**
     * 结束日期
     */
    private Date enddate;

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
     * 学习进度（0-100）
     */
    private Integer progress;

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
        Usercourses other = (Usercourses) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getUserid() == null ? other.getUserid() == null : this.getUserid().equals(other.getUserid()))
            && (this.getCourseid() == null ? other.getCourseid() == null : this.getCourseid().equals(other.getCourseid()))
            && (this.getStatus() == null ? other.getStatus() == null : this.getStatus().equals(other.getStatus()))
            && (this.getRegistrationdate() == null ? other.getRegistrationdate() == null : this.getRegistrationdate().equals(other.getRegistrationdate()))
            && (this.getStartdate() == null ? other.getStartdate() == null : this.getStartdate().equals(other.getStartdate()))
            && (this.getEnddate() == null ? other.getEnddate() == null : this.getEnddate().equals(other.getEnddate()))
            && (this.getFormdata() == null ? other.getFormdata() == null : this.getFormdata().equals(other.getFormdata()))
            && (this.getPaymentstatus() == null ? other.getPaymentstatus() == null : this.getPaymentstatus().equals(other.getPaymentstatus()))
            && (this.getPaymentamount() == null ? other.getPaymentamount() == null : this.getPaymentamount().equals(other.getPaymentamount()))
            && (this.getPaymenttime() == null ? other.getPaymenttime() == null : this.getPaymenttime().equals(other.getPaymenttime()))
            && (this.getProgress() == null ? other.getProgress() == null : this.getProgress().equals(other.getProgress()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()))
            && (this.getUpdatetime() == null ? other.getUpdatetime() == null : this.getUpdatetime().equals(other.getUpdatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getUserid() == null) ? 0 : getUserid().hashCode());
        result = prime * result + ((getCourseid() == null) ? 0 : getCourseid().hashCode());
        result = prime * result + ((getStatus() == null) ? 0 : getStatus().hashCode());
        result = prime * result + ((getRegistrationdate() == null) ? 0 : getRegistrationdate().hashCode());
        result = prime * result + ((getStartdate() == null) ? 0 : getStartdate().hashCode());
        result = prime * result + ((getEnddate() == null) ? 0 : getEnddate().hashCode());
        result = prime * result + ((getFormdata() == null) ? 0 : getFormdata().hashCode());
        result = prime * result + ((getPaymentstatus() == null) ? 0 : getPaymentstatus().hashCode());
        result = prime * result + ((getPaymentamount() == null) ? 0 : getPaymentamount().hashCode());
        result = prime * result + ((getPaymenttime() == null) ? 0 : getPaymenttime().hashCode());
        result = prime * result + ((getProgress() == null) ? 0 : getProgress().hashCode());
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
        sb.append(", courseid=").append(courseid);
        sb.append(", status=").append(status);
        sb.append(", registrationdate=").append(registrationdate);
        sb.append(", startdate=").append(startdate);
        sb.append(", enddate=").append(enddate);
        sb.append(", formdata=").append(formdata);
        sb.append(", paymentstatus=").append(paymentstatus);
        sb.append(", paymentamount=").append(paymentamount);
        sb.append(", paymenttime=").append(paymenttime);
        sb.append(", progress=").append(progress);
        sb.append(", createtime=").append(createtime);
        sb.append(", updatetime=").append(updatetime);
        sb.append("]");
        return sb.toString();
    }
}