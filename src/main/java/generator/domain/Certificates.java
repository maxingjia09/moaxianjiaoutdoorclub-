package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import lombok.Data;

/**
 * 证书表
 * @TableName certificates
 */
@TableName(value ="certificates")
@Data
public class Certificates {
    /**
     * 证书ID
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
     * 证书编号
     */
    private String certificatenumber;

    /**
     * 证书类型
     */
    private Object certificatetype;

    /**
     * 颁发日期
     */
    private Date issuedate;

    /**
     * 过期日期
     */
    private Date expirydate;

    /**
     * 状态
     */
    private Object status;

    /**
     * 证书文件URL
     */
    private String certificateurl;

    /**
     * 创建时间
     */
    private Date createtime;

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
        Certificates other = (Certificates) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getUserid() == null ? other.getUserid() == null : this.getUserid().equals(other.getUserid()))
            && (this.getCourseid() == null ? other.getCourseid() == null : this.getCourseid().equals(other.getCourseid()))
            && (this.getCertificatenumber() == null ? other.getCertificatenumber() == null : this.getCertificatenumber().equals(other.getCertificatenumber()))
            && (this.getCertificatetype() == null ? other.getCertificatetype() == null : this.getCertificatetype().equals(other.getCertificatetype()))
            && (this.getIssuedate() == null ? other.getIssuedate() == null : this.getIssuedate().equals(other.getIssuedate()))
            && (this.getExpirydate() == null ? other.getExpirydate() == null : this.getExpirydate().equals(other.getExpirydate()))
            && (this.getStatus() == null ? other.getStatus() == null : this.getStatus().equals(other.getStatus()))
            && (this.getCertificateurl() == null ? other.getCertificateurl() == null : this.getCertificateurl().equals(other.getCertificateurl()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getUserid() == null) ? 0 : getUserid().hashCode());
        result = prime * result + ((getCourseid() == null) ? 0 : getCourseid().hashCode());
        result = prime * result + ((getCertificatenumber() == null) ? 0 : getCertificatenumber().hashCode());
        result = prime * result + ((getCertificatetype() == null) ? 0 : getCertificatetype().hashCode());
        result = prime * result + ((getIssuedate() == null) ? 0 : getIssuedate().hashCode());
        result = prime * result + ((getExpirydate() == null) ? 0 : getExpirydate().hashCode());
        result = prime * result + ((getStatus() == null) ? 0 : getStatus().hashCode());
        result = prime * result + ((getCertificateurl() == null) ? 0 : getCertificateurl().hashCode());
        result = prime * result + ((getCreatetime() == null) ? 0 : getCreatetime().hashCode());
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
        sb.append(", certificatenumber=").append(certificatenumber);
        sb.append(", certificatetype=").append(certificatetype);
        sb.append(", issuedate=").append(issuedate);
        sb.append(", expirydate=").append(expirydate);
        sb.append(", status=").append(status);
        sb.append(", certificateurl=").append(certificateurl);
        sb.append(", createtime=").append(createtime);
        sb.append("]");
        return sb.toString();
    }
}