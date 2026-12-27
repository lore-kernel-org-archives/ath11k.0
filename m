Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12F0606A31F
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxc7bp2C;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOKkaJ7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NpmRVsmQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=; b=zxc7bp2CYyUy3zPy8F+UFC3G7n
	7L9LAffo3/pgOWfohh7TH5qbCRoVC2FgO7w7o1cwEh4nK4e3bJEXQgqHAcl4w0EkRRh5Gl29SDyoE
	7nLGVHNaiY/oR88aihaVkXaV1XvO+8ZN6zqqHqBFvCnP3biTUUgOfzZH3F+HqhmTJWlUektCG20Ir
	T6XzYOl8IGhJSReCBgZ39lkIK6nVd6S169n79UZMpxmqWBe8R0KxptcP0eyuyAHHOXhQFBGCHEyFK
	BVKMI2bKIwb3ZtkDS7ffWBfPpLkflP+qVck1AuE4+xPjMz8cLRP9rbJdfLfFL0pSYIlnQ5M7B5n1p
	c23VmWHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtQW-00000001EJB-2K1l;
	Sun, 27 Dec 2026 18:57:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtQU-00000001EIq-2OVL
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:57:03 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmXgo1049369
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6NO+sWnNGdAs+I+7SD9juC
	ryuzi10rEYtycANe4Q8GI=; b=YOKkaJ7z1nJ21L/oZmqWIG0WjEW8/zPd+JqTzR
	emFAzo92w77Cv+/vxyBYmTjtDb+KmXwKNsnHNRmG7N53wDGc24o3ChhrzSTNNcJj
	5S2iwyZY2xy1xAJ2eUG4DAj18duujyln5KAFACSHcy01xfFqNJcXi+JvAzpqOcI9
	fB5EStxhI/O99B/GuhTBfHZa/liAe4hEP5M6hNNzqvhQaby6UiyHE7Pns1oQcJgz
	ybii8ynzuiegUGl+SQeOIsXZPBOsSiU91y0ThmM+AE+rbaEUPerv07YWAwkEwATp
	kfNepQwjy4gS8QPEcESeCAI5Rtlwmx6BKJp6BY3ZWjOfti5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6b2qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:57:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so661155685a.0
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397821; x=1799002621; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=NpmRVsmQVk+QZptAywNEV5/D4flChdpUNNohF9Z8pZysHBHPA7gtSWLkIElszrHpNw
         s6V8mTSAfMm9Gr6+RlEVCfBVEWzWcW5ETLqeQRwxonVeqRVfucCftjES2Q/h1rc5kKGR
         n8eNA3xr67m6qKowgeMk0N8z1+0tj6o5dC0LtKZNdtrGaBF8218qRKfKbyUL8DHfFkwP
         j3qsIE/wZmtJu36tjJhbTh3+xZAXlMWt14aNJbE60818ULTsPfrmZ8hzMMdYNNeXlKF5
         k5bEC8HrFv1RLbOxqoOGP5lMALj6dhxPk6p54woQRt2+YEwtoyEKlmBjj9tun+U6itCf
         E4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397821; x=1799002621;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=r5Bjz5lS9rPVAVWEnRGiaxyzSJlgxjN3/dKVM7o9YW1q4lLGJ5iz904c4oobaw55es
         9rM2WLWsrDaqvxIAQoCzLKC2MNiCF4GdO7RtLoXLIC4NDU1c5g+tXRQ1EgmVDUaK8HuY
         LJE6PeusSP0NoTe4G0zr8ycWAS37fGmDoTSIDgRPo7nYaUhbCFaNywAMyAybhZpylKji
         9ulNeAQtmf3tEbnVxH343Jo9PW3MsxdoL5V2MPbSaeXYTSPfpj/BQRm0EAZwqyLDoDh8
         iF93s6W8UCnTD+uzmGMfAMstg34aTaggSNJ2q5AEhmEPTofjgd1D40mHcfG0N4yZrI/R
         ZZMg==
X-Forwarded-Encrypted: i=1; AL+hErHZzGx25VkKF1KeQylEgFXsT4i5jIcILX4nlKWOJXihVkVxmF/8QoVWWJnM44ZKDwIxaSF8Ahc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFFf7JgsqqJni8T/lYFws1Sz0TwDxwgjVVuiVRzN5pmHMAaIcUE
	6A95WCrLkWNByUCE5jY/kPuAXXH4gwrlpODPPlIYCwkHY3DdC67X0yQhPVz1hFk0NjgYRn5XSBq
	sGej5aZWbLfAbk1v+pAuaBxI1WU8IyD7EaOqW/QPBKRp0SBBlIhjwdmrKKZM3JVGZ
X-Gm-Gg: AZFdTZdLYNacDcRbEI4EifzCByOfROK1G+muQt8PTZZ2IQyx36kTObCs0eNZC3fw+Rd
	hU0SgacITZJgpDwgxtPkmIXW6q5U4k1XQIXIn6rn5sGVm+MHenv108FbFkmOrF+0iSnR1bRLD5u
	X5IHujpnRNED+0VYBuiT1vubtF8MbOl84jdahmNu+DkURTVzVw/4RvvoG05v2iLS1YQYGEHTMwJ
	YzzeKGFUHQiTmUcelhMOjk1zQKvTAVclsFQ6bJEWQQ0mBPYKjjmFS5ko2EpyZnSKZ/vITQdcREW
	8MKmHukQ7pZoOzjhW+4vZoUUc4ggh8icmksFCOCtRuwCIh2Rf8cJaBi+C4aXteNyCSCoP6ANVfp
	Ia6rCjUH3rcTTJ1XDhYxFh85EqxG5i088B//jNHSZIv+8vh/WIVCzyO/e0R8RfGjAcqpzTvEQcj
	JGOe0rJZBe7/t30Wexsy+7GNVlsRxiOw0AuSBrv43DQnIWFCXvpFRihy3hGw5PdFR3qPohxoqk
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213803785a.4.1798397820619;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213800985a.4.1798397820116;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c775898a2asm17282711fa.28.2026.12.27.10.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:56:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:56:56 +0200
Subject: [PATCH] wifi: ath11k: add sm8450-hdk to usecase firmware table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-ath11k-sm8450-hdk-v1-1-51011983ec6d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHdfMWsC/yXMQQqDMBBA0avIrDuQBKvBq0gXiY5mFLVkVATx7
 o11+Rb/nyAUmQSq7IRIOwsvc4J+ZdAEN/eE3CaDUabQxpTo1qD1iDLZ/K0wtCOS7by3lCvrFKT
 uG6nj4/+sP49l8wM16z2C6/oBFGJrKHUAAAA=
X-Change-ID: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uZuFWZAOOn0WcOJz4JvG1D0jmngRR6UD75L6reqIaow=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV96UbvPvZLMcUfBviEW3KI5+RCQ/pBSnbgil
 T11MdbsDxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFfegAKCRCLPIo+Aiko
 1QE3B/0eqPKxgehA4Rx/0LC5mgaCVwbdN7CKfuR/qHb/WFDQMQRaBpSs3+czraxxA4ebAknf3K+
 mVRw5atB/Oqdjk8a8llw1grSurfTy4Uuf6/pe1bDbDi+TNcQqbp0LnEc2F+jT0d1F2C+GtPR+HO
 RW5k/spxuM6B40OmBjipjkRF42kOgs4WvyXyZe79F1Cr/yI/YiZvNqW94o6puoS5a08zN8ah8k5
 sLnsLl8mk6bCmjez1IbGRwMUMvEoMcE4oLrAv0xcCug1BphJenh5YmGPG6UhxOAkU/S4zy8i3a1
 f+bsZzZMIi2KscGIbAjSt3dpgxDvztRwNLlypmIbLH6Qd1wp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: _uL8e_tghacMFAw-H_X45Rs-8LpShfOf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX9xoRJiSiTbik
 CBl8AiUKNMizqQMDJGZsAUJIys75znR7PcfPtHkopKhyhDFb7I+01DkemQGZ5SOReRgg7zP7raW
 xfoLtq5+6Sdc0vMIxqepZxYPnoqBh5M=
X-Proofpoint-GUID: _uL8e_tghacMFAw-H_X45Rs-8LpShfOf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX9bdF51Lt4plV
 srQ7dppOpMRCqx+QZ9uVoItUgQNeGdWKX1YYC0EeInXDnCaQlOFK10jl+8Ri0gXnEZ4gxNrijyc
 8ylRSMCWraSC4Frmq+9p0F+OrpfCypHSQo0G/aBu/qT5UxOBRkaBivFn6nW0lVkHxobgL1R2wjw
 48Ju4JJ3hnsrA2RObNbSQNU8mB+ySyhf3Q76x8N9cnsh3p7CvA783rL2NNrnau5S9zxK2dK0DPt
 xVvRY2WaFWcgFaGUDBQVQMU6HKJy9IAbiswnD2CvHCg8cEa4M8UWV8kUwYWYj43KJur44Hf5Dil
 FMiQVvc2Y0yA3nsv6xM2/tx8JG0/0ErEnbtRHUtTxETYa3iKogufOXZtPj7NeuyTfo4/G+eODf6
 +Q+lm4xWfuWQBEY1ykdzUUu10M+vSLcyfaIkkFFWj7YSwLVxqnVVGfkb48YTk/fnC3B1xSfoG2z
 1LyFjQgYDQa3OvE79Mg==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b315f7d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=OmfDWemAdIdMLaf02YUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105702_832007_C1AE3F35 
X-CRM114-Status: GOOD (  11.47  )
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

The board files provided by the vendor for the WCN6855 on the SM8450 HDK
are not compatible with the standard WCN6855 hw2.1 firmware. The nfa765
firmware loads these board files, so use it on this platform.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..c2821f50041e 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -1055,6 +1055,7 @@ static const struct __ath11k_core_usecase_firmware_table {
 	{ ATH11K_HW_WCN6855_HW21, "qcom,monaco-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,purwa-iot-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,qcs6490-rb3gen2", "nfa765"},
+	{ ATH11K_HW_WCN6855_HW21, "qcom,sm8450-hdk", "nfa765"},
 	{ /* Sentinel */ }
 };
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0

Best regards,
--  
With best wishes
Dmitry


