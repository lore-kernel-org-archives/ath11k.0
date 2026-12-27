Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C31606A31A
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T/YX9rIl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTNGqywi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L4HMG7oS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=; b=T/YX9rIliEXM1C
	m4SQWheuErMVPW9/B03IE6PwSoVsTlU7EUvjobAfIdAx2HRbg817XQVM4IMUAU93gQg7R7qPOg4Pq
	TVBns7OezdSqpAQCFMPFidniB6kj2XWdtKbMayijMQv7PvzMId2bZJ5VmGR78B6gNJuZP5gWkcU7Q
	bUw21+i3jvtBKaisfgCmji5Gt98/7hRoymcz0KAh7q1TaZ7hPWGQrELY3IIBLgM0oe+QIEyTVBYeG
	sFkP7miHIzQW5N6yREuLe3GqOL2POi0hWdCOuzwXSCa6pB0s7lVpR0iHEGIMQNU1ea++drOxuo79N
	MeEeDgdb121CTAafHVug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhufl-00000001GXm-2czn;
	Sun, 27 Dec 2026 20:16:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhufj-00000001GWZ-05tv
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 20:16:52 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK14KD1978058
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=; b=TTNGqywiOJTOEYPI
	rGXg4a1wltuQDucQ5IJVeTfDEJEvzWgCpa9E0bPFC/r5d9sBQiKc5E3xrC387yUX
	pUzAkSwqqvfTGduqQk9TrRj79ale5Snwbl5fLv5oWbZvDSy4POQlMZL1K6Q+6RBs
	HNcJ9d+D8ybdv55aPdWMb+xmmk77TdR2cS2Ve4jFK7PPWflM4Zy65eXdvG+GBqOp
	0Agc88olJkw78z4gFA6kOusyXGFudIgDvSWHljx5JHPhC6/qq5g2wYr4vb1mcRNK
	LmmGgykB2f0GSPF/FDq65T1kdgUC10a1xjEJJ6TeHqQ2vf21nEhknykjmv3HoEF5
	snO57w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb734-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-926510958b2so68478836d6.0
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 12:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402609; x=1799007409; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=L4HMG7oSQXvwuik2CEgjesqyHsHaFuwaS+UPNG0MyhJ80sErrlX0RHfgg2ngXk7lBs
         FDKG5Hv218uB6aH40o1v7a3U9Iwt0fBhhZvpCRHjcSO/FMPBpvgmMab2Yu0BF538ORRs
         h/DEyRe5FEVhO5l/5vLn8hiUc59u6vwO2qThjmtIOSzh+iXc1gbF6eIk/ZH5Fb0N7101
         OWWvWEuLaAUMt4EIrkYzLXKUDHqlf7bnUhPBZbl53Ws/5vdeAm/br9ANragG51qBT5h9
         cnLpe1EKIJXpUePwDYcwbdYAQyElbdrzIcS5SmqNdwtHSca3m1vxD3jR6mlhYpGXyJ7v
         4D3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402609; x=1799007409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=klGTco0E2uNQzjkj1AbrhuQBIYntn9VpqoAnIAmILi5w4FBpyA1OQuYnUAzUx0LHKJ
         psn/BivzLP1jTfwKGecrlfKXMJYqp1y3AMRg9LqjVk+PjoMhmrp8kmmHBBWZ5+y3CiZ4
         OCFg3eQL6YhdD4pE3K17PJw+t21VQkkKN7HDDfXLHgheJYnK/w67hioQe8/98CODkt+p
         EWReYaBNA3X+5JV5a02qgircmz00frPosjnB5+IAda8iI4YG0hufzEIYkfjn+KdvHokj
         njj4cOIG2rQalqc0njnGgWFJSVgWUYFQjI/p8k5edIl1o9tsyJbjHFlJdv2ikqGOvS5S
         oO0w==
X-Forwarded-Encrypted: i=1; AL+hErHCbmBOWj5Pxk9yLND8aWLuMCGOSQIaS6S647rUSTh3ajmWeCWLakm8WHsmu+6gA5axOtwZ86c=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6dfmuFqqwTHmbZnBK/Dc8EJz0tszcuMR+kZ/kyKRoK3iEj7i/
	t0wAtYSk+SnCWs2uIx9ffSf6h04a2pRi8xLKhUVlHv2Stjmq7mMTzlxGHyr89sLNGomdnjcw0F2
	eFG4xfx98LaBSy5ISO8wBom4MdJpDoOCgf4bOHjBl9pfSLCVWjegTbcOuMh5dhGJXUDAYbJEX2L
	U=
X-Gm-Gg: AZFdTZcfPO2Lbg0BU4BCu8bCxh3LQOh2F5W+twiOHxdAUefmCL5uXLZYFhUJ3iTuHBz
	CXK8I8XA1ABmRqS7NXDsrRRr5+TNSemLvIR3HYo5mgpj3B5CPgG76PSsT0QzB6O7OEPnaCB29T9
	Ii2Oxh87Fs9wSAi58RAf/0w4tECdUHY113I60t2c9RmxkUgWh12COeOZyTYvW4+ZoM/R1j1trRt
	bTgYsSkXDK4b5Duha0KiM9DNdapNPbGSmTeQGVX5H4RM8y/SGxuC9/H5B8xydDkprBzdhb81Flc
	oedERrKdCOzdJf9oTVhFkYnRA3KJH1xeYT2ODncVhqGH6jbqnl/CbO//1WTKipOneytRt1Ekwfa
	Nc8G7l2eQuiGPWyaMjsxdcpK8UrNy19qsVgSJru9zbthGDzyZBzDSpB3PF64US6QsScInTfoonN
	6J0H1GFA3l5MAtRj0uV1NVwNVa3Qtho589AmuomlAiRMViOKVi0GeSNCH/RQIzrksqzg5MsNX8
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910326d6.1.1798402609573;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910076d6.1.1798402609124;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:34 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: sm8450-hdk: keep the RF front-end
 supply enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8450-hdk-l7e-v1-1-1fd1383ecbf8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3h6Iu5waGTVVAvsWVmYpnbhbk0Y0IwW7b6hsfiFXV/8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIovLfg2klrV9xV/iY9WegrTD/P287lyZ7nk
 dMmSrljTeyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKAAKCRCLPIo+Aiko
 1eXrB/4u6DOR5dx6OtpyX+MaPOqwiQanIc3W2lKNggrm2UxuzP3raXmYsI64LRa7f1IK+uPhFot
 xIV+6tWcPUDNuy/DIuvH0wdMTpuyicoT37B9FvVzxPsojuxO35j8Kek5Nrhb7DuKRzlDvXBH3Fk
 uJHdSdJ4P0CCZV7LPzDVkEYWCywRoujNqLUKXtcsQftHKRMTLcYNeO33uOy7D8Q4Rs+1i2LcdVn
 B4S4cZo3Speqx2FY4gGm17FxlUirCtrwVvVgZMlHnQUXQY2OE0ksKBse3aWfOzxtiOFe/Xnxfmh
 OjWjliLrBAkzeTVpayHVSzwBn7CrEr5Q0kxVEYSL8E/1kpTj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Jp04ur9BwRMgDR6RDkk88JZGHQK2gvIE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfXz9t07uwLNCRX
 x1ag2YIx+MlCJhzC3ZbSPDz6B59RptXLnDddyp4SeCDtLVDp2VqkkrOqq3eF/r5ZvNSmQsi1zye
 at5f57w6VcbjNCcnZJiPgJYpliPlz9yTzhl88vkRLB1PdpMi+7o2dVQHEUKI1KHmMqz2hX0Q2wK
 1OWGabFP29IoNHbcsCSSlnkNTNQmdqx8mAUdCSkDbyeHLrpl3qXHI5+WNau7O2dFYCltyJSqh1s
 XQMkhQSJaWLxy/s1mETVQQpMwmA5BQUYZWVEi9PS2lmBqcH86aE/krxvJd0pDH/4VPPkr2bi74f
 HoNPATHnT7r+OLLcpdH3SDSAqAtkB7pW5mClmICuBY2T/DBjxJG5YUHqVYaQAdjQHBO53a4oFm1
 yLGrKk8fLT4Xx54cUj5jwhM3cnXpFfzJ84/11byTZFWSq2aKZ5T7lRSplui8LYdfwMzgoceugCW
 A6I5OsKCLROhcYZ5r3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX/eP83VFr4rjC
 2IsgEh35cRIz7ErX6QgOndb+7RL/wG5E3q6oV9/TRfLgppzNMFvlanH+2pWTKfcd4p2BcLZpW/i
 dG027Xp05iCylasAeAMBMYAfwGGEXlM=
X-Proofpoint-ORIG-GUID: Jp04ur9BwRMgDR6RDkk88JZGHQK2gvIE
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b317232 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=rbhnMeo_GO00hDvckuIA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_121651_126577_81152C00 
X-CRM114-Status: GOOD (  12.06  )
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

The WiFi RF front-end on the SM8450 HDK (QXM1075) is powered from L7E.
Nothing in the DT uses this regulator, so it is left off, reducing the
received signal in the 2.4 GHz band by about 50 dB.

There is no way to describe the front-end in DT, so keep the regulator
always on.

Fixes: fe79fbce6efd ("arm64: dts: qcom: sm8450-hdk: model the PMU of the on-board wcn6855")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index be0b209ee4f6..16050140a320 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -637,6 +637,13 @@ vreg_l7e_2p8: ldo7 {
 			regulator-name = "vreg_l7e_2p8";
 			regulator-min-microvolt = <2800000>;
 			regulator-max-microvolt = <2800000>;
+
+			/*
+			 * This is used by the RF front-end for which there is
+			 * no way to represent it in DT (yet?).
+			 */
+			regulator-boot-on;
+			regulator-always-on;
 		};
 	};
 };

-- 
2.47.3


