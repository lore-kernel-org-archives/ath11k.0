Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C5C606A31F
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JptIsjZp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/RT1EMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOxyBCv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=; b=JptIsjZp7jFHnd
	dw71PZprRb7GDJUqcy0THGT1IjwHG+fg5dQzm9jQxC6qNIyQ27C16NeczVDgilfBb/gSp0vGj4AOQ
	b+xYdyBDjQYShzjeFjp2ypICO8qtMTL2X3y1g02LE6wFJDP8CpAtSUpjeWLsS6fhYRD5pPlMq1DKt
	x5C1FxFOtcYuSKlSpbdDIAgoUt/+rbQDrQ/MrrcaSmGw0Txi1W+GnNl2dvB3W3Y+NBtNHi/dZyvj7
	pRtXP1hUZ23zR5QyJShgeQjqMnIzjGODXhwxHGlTPnj5qqJotEaTtCdJKCPH25wbd+e86dZZyx9uZ
	gK6cN/6xhparibwlqBhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOM-00000001Dyd-3P6M;
	Sun, 27 Dec 2026 18:54:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOD-00000001Dqi-3cvG
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:47 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRIrlVB1582755
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=; b=X/RT1EMhz5RvjoG0
	QlunlLh/sim7E6KFFhWeo5rQxCg6ZDv3khn5bkhNKbHXvlz6PmAs7pA5qNdzWhgC
	DCMJJUVMWVig/uB+O9fE2G6GN8lJtmswymVn7qLdmVL9XNRmYhCSddaLxFAkbqLk
	ky4TFf2LPbBn5OzQSA0VniztaHHGgPhU7JAPiblbvX8q34V+RzEd/utox9AmGODr
	B/os13NAmVd0vhiNKOnoiQnYMXHHt4FlPFtkwhDyHu/CWKz3wS/RPPML+U/fBOVa
	//masKhpYLpeUh/YrgFtEUqvMwmvU7m7zJ25FNkjuBxJhCVOB8s984DLzu2qrRg4
	GeZMqA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk3r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531f865af0so881978785a.2
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397680; x=1799002480; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=;
        b=XOxyBCv/6ASwwlkCWhQjvyZcShuk5gwMEmzmpnYo2OqYj53tdJyjNzQfFm9sC+R88n
         XB9IPi0n4vBAz+Zuq6mLFkJ6oUWnyjK2V18npZXcZFvyaniEsyNr0oVThfL5KfLApz1W
         55A7zFGxxUnIIAvKJP9f1ALOJawQpvw6AiJAroatQdK8cZt8Sp+FRaUdedp6ocZb1HVG
         ktuGWTU98YeQH0ZliRqaiDraFT+YX+3ysaTz3gYOXaYut82D9rKFGGLPraBYly6rOzRw
         KcorbNHcy5S6baBDFEIdLeOrZ0Jt29jjNKDc+l+BTdR4iQ6ywSMVCE1z1M5VSxR12efm
         BYAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397680; x=1799002480;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRiX9qBI0SFJQejSvR43jCKO2ft7g5DpXJeCs7Ja600=;
        b=rh12OyNd2kFMgEkKcvFAjDtoGqPz1/sm2ml9VNS880copiOUre0B0Kcl7Vl2nzvDy9
         LxtwBI4V35+rVc1ng2PVQh25pWQS2kBGqIxJoF574BljiPWxXP3pjJG/Dl9m+LFmOfoZ
         XxX2hgJahjBvliseCYOe0MPgMNZ05eZ57cYCYB5OVOs/rAWOf6RA9Zoc8KfLY55qtNo6
         ZsSgHLnFbQt4JmQw8ytdLKy5fYQQmBtvAML1HpF6wJ4lPgzDtkQO/4RKkOUa83R6iikT
         H9gesH6btvM3K4cKphnEoUvXR/7K7ODfamDbxEk81aMHdhufjr5t8mB9Po5xi3XQgO9g
         KwRg==
X-Forwarded-Encrypted: i=1; AL+hErGjEjAin8CqqeccsLzF0vfWNV9YgfFzGXzShGCihGJ/Z0OTR/EIDOXXDshuwKdefG8aNWqPFsM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGI9VyJ6EhB3x8y/00mFTS3e/eFkUKpXR8IKBsb5HHsDUu+dsog
	e37b1uhZCayNoPYR8U1f2ovuTJ2rFv0Vng1Rak+cyNbkQDXtIrUSLpq4CugUow7OYNd5JoVFnQi
	zviF1dfpq4aDOzXKgCLCj5gdR+sSdEbawtlB6Y8aZLhgPGKy46GAAtAe97uLD9PYB
X-Gm-Gg: AZFdTZeDwJNXHfa9HAuUhIU81HEX6B/uoj1hxKV4a8MZzV0ThN/xS+vBJQfbfQTV2WU
	4L24mJ7Td7l43twcIvPNn25nBaC/lUpfJFvFvlwKEZl7NVDTslEEu3UlrXw8V+zgUOie/cOpHy5
	7yTc8jQgqvNGcIVzAhgCIZ8DaMPd1QpvJid+JE8pTtiLTJYV4JHiRVC0vs+7AeUYEbnmFS8c0uU
	b73sxMxAV8hTnyioTpEuTTkQwKclSNZXKmZcZcyAWhXIa8JyDZzkrUnBoj2v4PG09mVGga1vx4O
	6Z9R0zirqb6pS74kXmM6o3VXBnLAOGVQyQZFYSJvtV7qfr1ST0ow1fuJO0laZc+sHT5kLy8V6NJ
	Oe52WGcUOnA3uNno7QqoxL+FimdUG1m9kvOXUtUPxp6zxNx7ii78ZrxOmkIK+qUiCXAS3Ucq8Cg
	jTEn5UQ+83Y0S6LPVNOGO2U/C06l3dcLq/rF9hyBC5/OFQV+FuEhTZbb2pY+NtFlRT3hAnTZlf
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr3021068785a.83.1798397680335;
        Sun, 27 Dec 2026 10:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr3021065085a.83.1798397679834;
        Sun, 27 Dec 2026 10:54:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:06 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-5-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6192;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WXallmlhTM0rqP9vJ/Tj1pXlOg4clWw1g9txui6LJPk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zh3E2ldDFF9+2LbpQ/adgkMCle5pGty/T04NVHzkvzz
 Pr+xkCsk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQAT2eXH/lfEzdkkuWLKMin9
 Wc73uIIrz6+IYjQSUQzf9tau5frLdcG35etsjI683u9+kjvlHq9kkfKK4qAFPEK5t4UK/+t9aNt
 lKVkbs/P6jdbeVTzpPuq/GY+w2R8Mebfv1xXVCe9/B4bWC2UmafJ/0tnjIpvdu6RKTn3f4UfXZB
 tL9U4wdV869Cxke7VY5PRNN2cyF6m7Fecp7Z+xOOm2pr7mJxHOzqmTWi4KaYb5zl7NE1EdOn96Z
 av69RnC6wKnHnteNjtWlIMz1r2vNPpEc0/rRon/sh+U5s0s0TiovKLRX68nceWBSPtv+4tFumzU
 twuI9WldXynCFfY1l3e7gPRjyefTpn/lv3/yzYcj3WwTAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b315ef1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=HUr4GDXI46vLnc_GqjsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: N2Piuk6CrohX9w4Xm3g3qOpRCnpK8S7-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX42NiWl+odGj/
 yEyIRmRKQjG0q/KXsLQDeS/pPYCLY5LIaufCff5sTvbBpzZRCnD/gu2+1ZXKGUIOAOaYxoBoxcJ
 xtVx4Z22nUv4TyQ5qOqCr9n6PZ4Fx1g=
X-Proofpoint-ORIG-GUID: N2Piuk6CrohX9w4Xm3g3qOpRCnpK8S7-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX0YB6oHm7A8fn
 MiMjecd37kWhclP4sNlTy9oKjCfdcdWUs++JVEqth49VbvKnTWli2+J0JuH1NslGBi4hGokVTMS
 9qz2YYhS4IoLKxUE5MQ9H7/x6SetEXe2+4AiTyzPJyoPu98gJ+vOTMdGbyUsHnGY4N9Qg5Qy6jO
 ch1HztES7J3gavwJr1xGDKvP+GMNFt1rr3qm8OBmjf/CdAW286CPwU7QxFLYiFmtkkvjvknSqfs
 YHib4fjr34agtpOYJUj1q3oS5QuMoVEsMogCSFPWYxoFFMGxW2E78fCJ38gtK+w8SoujFKqui0m
 6nyuiurnChHM1Bs74NxCYs/0VM3qVbym6Yw6J6rV13uPikdEXrTudPq/tWc6Y2qKesrXUNkbNnp
 3JYOsxz05+N0q34xOdHoD3HOxaZd7MrFpkWz5JE4jxxhco7Wlh0tU+ClI4sQDiRLiYRES9yqLN2
 Byf6e1EiL3dAcatUFdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105442_064552_F4903AB2 
X-CRM114-Status: GOOD (  14.98  )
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

The SM8350 HDK has onboard WiFi/BT chip, WCN6851. It is an earlier
version of well-known WCN6855 WiFi/BT SoC. Describe the PMU, BT and WiFi
parts of the device.

The firmware isn't (yet) available as a part of linux-firmware, so it
was verified with the firmware files from the vendor-supplied package
(wcn prefix was applied to Bluetooth firmware files to make them follow
upstream driver changes, vendor provided hpbtfw10.tlv and hpnv10.b06).

Bluetooth: hci0: QCA Product ID   :0x00000013
Bluetooth: hci0: QCA SOC Version  :0x400c0110
Bluetooth: hci0: QCA ROM Version  :0x00000100
Bluetooth: hci0: QCA Patch Version:0x00001017
Bluetooth: hci0: QCA controller version 0x01100100
Bluetooth: hci0: QCA Downloading qca/wcnhpbtfw10.tlv
Bluetooth: hci0: QCA Downloading qca/wcnhpnv10.b06
Bluetooth: hci0: QCA setup on UART is completed
Bluetooth: hci0: HFP non-HCI data transport is supported

ath11k_pci 0000:01:00.0: BAR 0 [mem 0x60400000-0x605fffff 64bit]: assigned
ath11k_pci 0000:01:00.0: MSI vectors: 32
ath11k_pci 0000:01:00.0: wcn6855 hw1.1
mhi mhi0: Requested to power ON
mhi mhi0: Power on setup success
mhi mhi0: Wait for device to enter SBL or Mission mode
ath11k_pci 0000:01:00.0: chip_id 0x0 chip_family 0xb board_id 0x6 soc_id 0x400c0110
ath11k_pci 0000:01:00.0: fw_version 0x110c80c8 fw_build_timestamp 2021-05-25 21:43 fw_build_id WLAN.HSP.1.1.c3-00200-QCAHSPSWPL_V1_V2_SILICONZ-1
ath11k_pci 0000:01:00.0 wlp1s0: renamed from wlan0

For the reference, the driver looks for the board data for
bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=0,qmi-board-id=6,variant=QC_8350_HDK

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts b/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
index 47519654640a..bef47eb2dfc7 100644
--- a/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8350-hdk.dts
@@ -115,6 +115,70 @@ lt9611_3v3: lt9611-3v3-regulator {
 		regulator-boot-on;
 		regulator-always-on;
 	};
+
+	wcn6855-pmu {
+		compatible = "qcom,wcn6851-pmu", "qcom,wcn6855-pmu";
+
+		pinctrl-0 = <&bt_en>, <&wlan_en>, <&swctrl>;
+		pinctrl-names = "default";
+
+		wlan-enable-gpios = <&tlmm 64 GPIO_ACTIVE_HIGH>;
+		bt-enable-gpios = <&tlmm 65 GPIO_ACTIVE_HIGH>;
+		swctrl-gpios = <&tlmm 153 GPIO_ACTIVE_HIGH>;
+
+		vddio-supply = <&vreg_s10b_1p8>;
+		vddaon-supply = <&vreg_s11b_0p95>;
+		vddpmu-supply = <&vreg_s11b_0p95>;
+		vddpmumx-supply = <&vreg_s2e_0p85>;
+		vddpmucx-supply = <&vreg_s11b_0p95>;
+		vddrfa0p95-supply = <&vreg_s11b_0p95>;
+		vddrfa1p3-supply = <&vreg_s12b_1p25>;
+		vddrfa1p9-supply = <&vreg_s1c_1p86>;
+		vddpcie1p3-supply = <&vreg_s12b_1p25>;
+		vddpcie1p9-supply = <&vreg_s1c_1p86>;
+
+		regulators {
+			vreg_pmu_rfa_cmn_0p8: ldo0 {
+				regulator-name = "vreg_pmu_rfa_cmn_0p8";
+			};
+
+			vreg_pmu_aon_0p8: ldo1 {
+				regulator-name = "vreg_pmu_aon_0p8";
+			};
+
+			vreg_pmu_wlcx_0p8: ldo2 {
+				regulator-name = "vreg_pmu_wlcx_0p8";
+			};
+
+			vreg_pmu_wlmx_0p8: ldo3 {
+				regulator-name = "vreg_pmu_wlmx_0p8";
+			};
+
+			vreg_pmu_btcmx_0p8: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p8";
+			};
+
+			vreg_pmu_pcie_1p8: ldo5 {
+				regulator-name = "vreg_pmu_pcie_1p8";
+			};
+
+			vreg_pmu_pcie_0p9: ldo6 {
+				regulator-name = "vreg_pmu_pcie_0p9";
+			};
+
+			vreg_pmu_rfa_0p8: ldo7 {
+				regulator-name = "vreg_pmu_rfa_0p8";
+			};
+
+			vreg_pmu_rfa_1p2: ldo8 {
+				regulator-name = "vreg_pmu_rfa_1p2";
+			};
+
+			vreg_pmu_rfa_1p7: ldo9 {
+				regulator-name = "vreg_pmu_rfa_1p7";
+			};
+		};
+	};
 };
 
 &adsp {
@@ -373,6 +437,13 @@ vreg_l7e_2p8: ldo7 {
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
@@ -512,6 +583,23 @@ &pcie0_phy {
 &pcie0_port0 {
 	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
+
+	wifi@0 {
+		compatible = "pci17cb,1103";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn_0p8>;
+		vddaon-supply = <&vreg_pmu_aon_0p8>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p8>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p7>;
+
+		qcom,calibration-variant = "QC_8350_HDK";
+	};
 };
 
 &pcie1 {
@@ -769,6 +857,20 @@ &tlmm {
 		"HST_WLAN_UART_TX",
 		"HST_WLAN_UART_RX";
 
+	wlan_en: wlan-en-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	bt_en: bt-en-state {
+		pins = "gpio65";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	pcie0_default_state: pcie0-default-state {
 		perst-pins {
 			pins = "gpio94";
@@ -821,12 +923,36 @@ sdc2_card_det_n: sd-card-det-n-state {
 		drive-strength = <2>;
 		bias-pull-up;
 	};
+
+	swctrl: swctrl-state {
+		pins = "gpio153";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
 };
 
 &uart2 {
 	status = "okay";
 };
 
+&uart18 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn6851-bt", "qcom,wcn6855-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn_0p8>;
+		vddaon-supply = <&vreg_pmu_aon_0p8>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p8>;
+		vddbtcmx-supply = <&vreg_pmu_btcmx_0p8>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+	};
+};
+
 &ufs_mem_hc {
 	status = "okay";
 

-- 
2.47.3


