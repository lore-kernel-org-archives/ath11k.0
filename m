Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F227E606A337
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 02:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rlqww2Gy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LiLt2pvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=rlqww2Gyf9+cry
	4I9R6VqA3v3TayTFXU0zMc4Pf/NtJgaeaC6e7N4vqy9XRIovQ1/T0EW0RpM9k0YJxLKXpk5NHQ0gg
	r1o0QMvWVdCoYj/vK9pGWitikUH0WGnhSqtx09NhSyKCs5jfdnStsDHPLHxTwXCQsmTpPEnBVSkoI
	aczhc8nN7LQw6CkQdv7242rPYjG1sQpDei8+P7r4a8ZvvMkoyNgijgPan+nTRTQ27HTGV6BHBcfiY
	q/skh3iHl8kXaKY++Kg+YM43QccXPbM1UxkmEKlqCyaOGt3Wj4Fg+mRWrv9zUFw3smRgk/JDdQDEj
	IKtvh+EIVO/4bCVItGtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0I-00000003vba-1uQH;
	Sat, 19 Dec 2026 02:16:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek02-00000003vQX-1hKt
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:45 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR6FF013731
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1p8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5574bcc63so22212525ad.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=LiLt2pvR+pFIjfEhrt+gNS0LE7mvDx0vuznvJ7K0uS83IBRjLfnIl27S38qvUmY2b3
         iowsMnSDaSOl/s5AU10vmr42LIfFYfl/lCPXouOjztMfV+8smwh0TeyUsiVt5fb2bozY
         tbXmh6MBSn4lo+MwvaTYVZnuDSKGWvf/ewN3RMg+w2UVyXTSydPsvRRoz7rx9Ict5IzU
         aMRsgw/N3AOqNiC7fF6PfB+cSmUxnv7jIxqXbSI3GwFIhografSDvbgMBRgydAMyyrnZ
         1fR866M3BUuUfQXhI0Ay9t5BsljG0S0z/Xuinip9KogMBSQQKDfNpXPssYRfV4TmOdfZ
         fNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=bMhdSU2IEZO5/gJ23B4WLViDxGtTTkhD3xxc7le7//kgHXICOgoLThzm+cipMfjK6m
         loYOyoaMPwgkEtuhElJV/IijIH59eP9i1qoJP/jfA2NV/Yi0rLzGNQX6NDBpxsdq3J/5
         +/F5P182Dr6wc4RVXuemHMBUw5rZO7pFn8i+AJs5cSrtSNW64KcE0oo7eN9M617m2swg
         Ido8dJcJy2EBCEcl+2cW0KZEDBUBBkhH5BnfTp1IvszNmiyC9LiMDVKZZ8KEcwi6DGla
         SSiR/ydT197rRz/iLo8wHuIJZryFXu8RV1fumxVOQoWI+XrJgDruEbSPX2TqkTXNI2/q
         Ladw==
X-Forwarded-Encrypted: i=1; AL+hErHUXzOWrApVKJ2HGvHx7JX7ci5C+STvOQiZt9Ug7BiEAFy6s7q7hn8kyJ2soL9gbIUEACwt1TU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGFggD1PdjBuCceeKjwRDDG+fTpJbkiTBNkX90zlwZqMCGL4kOl
	T71BT8KykGNRMLtcAnqb+Ub6KskUiXBuUPCqnvpHrYAGzgn+fNoeF7Zt2Um3PXLjFE0OiVfnsls
	QRzdPiYxGgLY3FhFrMi1FTUSck80A5yictZVHzkv0kH78aWGscQNkPnvYiaQa+VhM
X-Gm-Gg: AZFdTZdxNSmlxNycKWcIItGvNikVRybsBOj5it/vRmO9T181Qg/Py3r+XYxpw08isbJ
	gxU/DBnEm10Tzf5qq5RL22YmAWAHfufR927ggpB2HGQn9PSLY/zv9eVciHUwZS+6uJDfuGeiQbH
	6OxgU3i05eo2dz2TMlB3UFaDUqIiuf3AEq05WmbbHGtT0F5B+1LCmf3K7jplWz1MwjhjvAO/Qmb
	xy6tB7QagOr7iB8ryMzc20S1s+65X8VTxTiDL2s4tsEUZlPQFK95Iy1rOyJB7qVr664U9lwjNCX
	ETLrJjMHpKwmZsRATINKGfN19hVD9Oym+dAx4Lb1y6ZOJxwQAhENZGXw6E+wSlnHtGA3g2Qkxm3
	N0/+R6mLmZpz1DYPNvGBiB+WqSMXapkZwPMFp20klOwmo9GOQ8wLEaoy3YBJf6x31BnZyNwVKly
	Y5qOPM8FnSm4siq14rY3E=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685115ad.27.1797646600340;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX6e54Kfww4l2o
 GPEHwj5CIz0rde9OwKwSCjvwPlsBorU92KJf3ZfYJQBIQPHztvUGY/CFyjMKsbXeXHd4XDsfjJH
 T3IJ/HBnm3EnOT+bRCdjdYxsOwlwL1M=
X-Proofpoint-ORIG-GUID: uD2YCKHPxXKX1v6gfeqvR5wyeUK2CeDp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+e8DEhkP+bge
 aEHR3wYRdePmFL+Lc/Jh355JVbYBZnawmr+eWmE1RN/Rz33E7PS/ZA/6JTIb13N3FOqsOCqSL2a
 iw/vqbh2+aoAXUYX7dqAfH7j+9F3Q2SSGyA0a5PfoTpcsGv2EYPUZBZhE5wYaxLmlpQkDjtxlhf
 Lyc9Kt0kYZQdoujBsgSQmV96THH3T2RxIDJjhkGE3O5GDs0TRKM+QdKqASKgWmK5/Vhgae8fEuQ
 aKksPw/NSCQiAURKShUReCSx2tzihXcgqznTB2wDSxHUAHbZ+6yK5y+eUVOd/AvcFLgnGfEDJkj
 EXWoCUqOduXxvX6scv9jr5yxOXrmJisf1p+fp1TTEm07D9XZltP3oAIyml9q6tcoW9A/0t+wqIk
 LcID4QnIErBCrOYdqx9i18aG4LtEowJfNsvTfACjnv9V8ReWGqyzqAwv+XNiAyMzPxgqvQ33McC
 M5eJ9KABW2kCHQZy1uw==
X-Proofpoint-GUID: uD2YCKHPxXKX1v6gfeqvR5wyeUK2CeDp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181642_610900_4485F8A2 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1


