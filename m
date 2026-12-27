Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC39606A320
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 20:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wV08Us/z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BY+3BM17;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxKP8f32
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=; b=wV08Us/zzfwUt6
	ZKUPIQXpX97u8XpFCZOj4JIBSj+jtzCa/WzaurUv7BkPpVLYJ1WjkFQUa0XoJNNEzYvoWn2gpPm/N
	l4ctxnun6JLUjxT9iD0asFaQOuY2TavcFgIqUIyz63qqSkTOqt/CjoNaBTnQcxpn8wM1N8nqUC8N/
	SCUJ191s8nUXdoFBOfaL1RgN42F7SLDvn0Zg87n5OeEv/YxDWZcbG9bU4yIIOJOpqSwQySBs4DEE4
	PdTh+fSvnkqWH10hKV53AZl09yCpp9eTi6Ff4qzlIk24oPsCU6aRv0WPTB3Q1nR3yieyiSSWqafBe
	OpH8HX4AwSt7lP8Obu+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhufp-00000001GZX-32PR;
	Sun, 27 Dec 2026 20:16:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhufm-00000001GYJ-3h8W
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 20:16:56 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1QWg3247713
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=; b=BY+3BM17u9C7IzLL
	KxSQ0rOwo8zTd8+313CgzrhV/xTZTLrWDbNXvjFVtWOLTwmSYl2FI5SykDSuKWiI
	0hk3Z9SzYY/Fxibrilz31bGRyg9lVC6C5K05QK7RuBhu+Atmrii2HVkTZc3+Y2Es
	WcCvGIHJDPmvPVhLBAE6jI2UblHvHx94OATbZJLBInyxW0eF8hykEWmvXeYUoyqX
	yHgqaj6SN/0+4fO1JlowsiEsEcvxEY59hzH3lHolvShN7F9sshC45Z0vJpEbbLHr
	d1D+WUyiXo7glIHv5Kc0Nhrf4x3o+6p0/7D8mc8V5TJLrWYO85eLMsm+J4oPUyVJ
	ESlQaA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjty6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so947759085a.3
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402613; x=1799007413; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=gxKP8f32p4LVQ6hRm+PK9to35HgjkMAjdC9dI2L+2TxgEL5s95zIkiz3y86zd1+ze5
         Abyd9P/NpybMPkpUr/zbzaVcbonQMYGlCd/e/jQJvrJkubmjOY1MXumN/W8tYP0vLhVW
         HPysDdOxziE/32rnj0aE6+gnNtx1xYsidrXGBDMK4SjTXjrM6qnqLOy12K4d93Zufqzn
         ECk7QlqggEmn8dybh1b10fMynRpK0XkfGp+7/cA83+Is90RNLuz0yECkFOUvkc35jGlb
         sA3VMzUUJ3XqDXBw0J7kY0aPO2/MkOBB3nfoUA9J8kQsp1b1OXKnqM4OoNh8JfP+Rbd8
         Yb8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402613; x=1799007413;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=e33+8NyVuimMITIy6DHUpkSuw+gWVysIgsAvVqwnC4oxKNhIaZZJiQ8mXav9HQ9CzZ
         jEUb5WSbHbAWTamtZeMKtq/aEDAFVAe4frTyZprIGNLlmAsg6a0Ko5J9b2gRbdwX+NHy
         IXAMePPVd2rGzb3T1g/af+B64ok90r0hEa6MO6Ac/DLSfV+WEJSq7PcwtgygkLjarRdy
         v3/iVW4VbHsVdFp+pUh5glVBdIjVmD3Wd3VJgtaTcRi0xv6iHmbLDZQX8j/YtKI0DPRr
         4VyNhKk39VUDS0Xb5TevlQKrEShxmuZGpmiwYEttjAWqzgAGO8aWHlF4PLze39vRssfh
         DHnA==
X-Forwarded-Encrypted: i=1; AL+hErFVPik+8yWv60I80wfzb95sgzY8T2TwMcoCH60sCCS6mLCltHKDcD/eyOv4jpZQvHkNzlf9Gz0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGmiSoJwY4dffEkc4+wAyAbVmIz0AKdPJve3p3mcbRi1igI8vIh
	/q1yA3RERx4vt+w+AI5wzM3FQNT0EKh6HSQfuSxrweQ2Ik7b5TIHDzHkXLdaJ4qUmxUGYjuIcY/
	UMjcdTPh7MsEwku0FNJas8yqQVjEL427Hac1xxO9gl2kcDgpqJzeRnyF8HhHSTsyt
X-Gm-Gg: AZFdTZdymfJ9uahdPRQWf1ZGpUtHhwtWjtM5I0jSf/gKxO08JiRGmrwdD5ca2LK1S0F
	iZJPYu39aH+SfW+uOHjHsE4O9F5yi9jCLVGZQRg2KzaQ0lwJ8xhaiA7rWZbuT3IhlonLB23KTrI
	MpZzUX7BB5GjWZFtqcslPyB5j0ELexHqhlPtzAZekojW77LkADrmr6sRNtJxoICINwlyjy+IGbm
	XQfFvs/nisyGqUJY3MLuvRRekNe6Mk4HNrRhQ2N2pZhqU9u/bMeu/LcT9kSc7IfR+yxIOpN2JlK
	ogfunWNydoKr/1gdXwnVVb0CJEwOl4F5GGI032f35Bwj75fIIbXY5WJ3PM4I8yaS2kKhzSb1DoY
	Cub/U8ngd+kjtouwSV5bhDroIHXYy1XxK0Ljnw74EVoGgbzj+zDBW5+V1F9Mn/q8LYdjG7M6FqN
	8QEk/lrYp3QkTsii+hhDzxvKR8jGwsRYFL/YEd28NjSh5NY9iO3FZfGlu39NQBnkOlgL+xMBx/
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546654185a.23.1798402613397;
        Sun, 27 Dec 2026 12:16:53 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546649685a.23.1798402612899;
        Sun, 27 Dec 2026 12:16:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:35 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sm8450-hdk: specify WiFi calibration
 variant
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8450-hdk-l7e-v1-2-1fd1383ecbf8@oss.qualcomm.com>
References: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
In-Reply-To: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=946;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ublt8a1EGX1WtCX4dd+HJeZO71IEw6MM5jB+sBGImUY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIpxeJNigA38CinXDvVyWAWEITnyVpjTnr7X
 tTicPRz3duJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKQAKCRCLPIo+Aiko
 1ZZZB/44necsYpwjhk08zqNJkbkvNgWFA2csbetcMtLQQDi9UFdq5tFsX9vhdDknm8rWzaHrz6n
 9cqA240z5+J3DHiIgT1S5yZ0k4mcwh2g1R+5a7tulxuBS6K8nq5bt1JFekIaCOZfV2xoFwXgcYE
 pUpnhcJB21febTPYWBBZZlYk28EFlbdBNIILSRkwHAxYdR5qSkuQEdx9KfijNuhlIj4iGyI0Ana
 KfD5QlVzaDBUk8OL6HpMjLH0GB6A5pTgKxw3e8J/hlKJkBkcUyXP0P0QsU1GKWk9FbcoU1In2T5
 KklIfYi+mPXs85n/o6SnbTlQReMHu6Xtzi/CmgHz4YZ38Rfj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfXxRBSUgzdzbCX
 aUkU0SpFx7mLJMf62Qourm2qgkthw4BRS4o2u+2cEO36g0+EoBKaqcU2tfnrFFabqCZjxdPSwVt
 8xbfTBNU0iqAn3eksRuolzlFyXGQkVw=
X-Proofpoint-ORIG-GUID: P_XMX1e52UOwaLbZrf7sqDKsG0p--s-W
X-Proofpoint-GUID: P_XMX1e52UOwaLbZrf7sqDKsG0p--s-W
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b317236 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Ci_DdOp3JmI2WddLBCYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX5akeWjzBiVhD
 8jDsa//IztwsLEPCfHxX3cL9mlZLPgxGkKyTxWbxoncQgm9+eQZNb5FySjpZT/o8S++bx8mIc0V
 TxK/bmMS2TszvuUpC8MlLtrTp3k5WUqKfWnYRBcB4LdkPZ4JzFL5iKfljndYrevQcYl8qr+NqDx
 dCIbTAAanqMPQwe18m/39A7JXUSHXvA8zIPbxYg+G0HD3iwJim1tB3H+joTY38+zeFyJcekE1JK
 5tZ5Wcj1zpVevi8HUJmjBKeU6pT74H7AmeRwXaL/FuxfMp7czY3aLWEosRAFwoIEuFmIoU73VpX
 WaeYLn2lgGVTgTD7oL1ZuUZZFEMkVruH7p05Ywp+ZPKd8Me1j799UmJy0rXzjOnK2ofvBIY9w3n
 /wcnUKv4/rnrKEi7XG6rPEj+eJ/u93fEgr9UO291TwNM8y/KMofWvCtHClRf9o71mPE7opH3kqu
 OkCpZD2WCToqLbBKlwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_121654_934956_8F9229A2 
X-CRM114-Status: GOOD (  11.02  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Although WCN6855 on SM8450 HDK is programmed with a non-default board ID
(0xa7), nothing prevents other boards from reusing the same ID,
resulting in a possible clash.

Follow the lead of other boards and specify the calibration variant to
let the driver pick up the board data for this particular device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index 16050140a320..e4cf6cdcd369 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -777,6 +777,8 @@ wifi@0 {
 		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
 		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
 		vddrfa1p8-supply = <&vreg_pmu_rfa_1p7>;
+
+		qcom,calibration-variant = "QC_SM8450_HDK";
 	};
 };
 

-- 
2.47.3


