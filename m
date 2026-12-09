Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78951606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 04:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+CwxLoP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFBjiLir;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8K9qnSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=; b=W+CwxLoP3u7bBDnqFVs3bfh0Gl
	PiqRc1fQedpNahguKPlg4xqYC9iPSR8fuxh6aLg2ARXXAXjGX/gWqpBE2AUBUpj4qYHuKjWGUVTjU
	zPKznGC0HzVOnIdm/US90fJ9mULRqe9gS2mLYBBxiLRLNefpgJwa9qBv5NKOZC5fH1bw6xIdRB9GY
	ACfkjUZg2Y4I6wL04ifc6pF0weCOO1GCzz00r7uR3SHAN2vO9GT1F+JXkdiNdlYWJxAVXxs4bPDyJ
	crQFmzTv7V/gInB2svLmPnLX3CJrktL6AMDNpDfDnT/Bj6NgaLCERIfnP3h/ZOpTXJ3Nd61urvqMU
	F/ac2CsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9dF-0000000AqwF-359m;
	Wed, 09 Dec 2026 04:50:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9dB-0000000Aqvu-3red
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 04:50:19 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94BsPc026523
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 04:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YI0x4cMy5S4URa3ZIOQ4Oa
	nUTAIBbR18G+0iT1+7J6o=; b=MFBjiLirLMP0tcQQhHwW2F3hGVfAPhbQr+OqMD
	kivAbYUIEymFtgkm3nYQy1HB6YD43eRSOSxrE1xx+su1/GIcMBPLgz3YJH0n4F1J
	lTZ3F0Q7fkQr5XcoEfIiY95+6fi2nmMooK2FijAlZdpFnPyecAZCtr5CAdjkPHfc
	BxtAAyhYY6kCSytUlK6L9Xp5Cduq90XAqNKYamDKmcEy4KFwlSWOZ4zLBCtkiEnl
	WUnX6frJiKUdfMoi/DSOIqAtI4OJbki8CM62sWoyDA737u/Tuqc2eX7MZ4cxrO2Q
	KIsaC/QFGtNo6+ggtOjgSjlmBKIhv900Ve3TujLbNLipJTzw==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer9pvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 04:50:16 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade585746so302691eaf.0
        for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791815; x=1797396615; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=;
        b=L8K9qnSikMzBZqlYThH7IWNOiKdq/mOrlekUPhIOVhjSAgwGH+3abv9dyXRP5G1YtE
         klO48QkLZmt3GkTSFtrSXGkN/vdoPHdM1Qoio3kxmg9wGcrFHg2TvK45NFM3tsC+GZG9
         mcoHzO3J/aJmBfgL+dPq/O2mJcTfT5glVHVDGLwk02AW88MD1y4EFFVpi22fErpYSB2T
         2anwcoXg5plPBAXHF5DqPLfnVBEUfW5osSG+vy1EtAmixnCQE//BsZRu8PRQgs9XhU8W
         GZT7XBOXrIw+EMtjAmM2UIYUdlEdwbZXb8oifAivntmQqc6cBlNXSxNUDk0CPsVsU/mo
         5Abg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791815; x=1797396615;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YI0x4cMy5S4URa3ZIOQ4OanUTAIBbR18G+0iT1+7J6o=;
        b=cc54cZWJzRZh1De+lmSK3IwetUiEiaETeCNger7X0ZI6PxZIdYLDJjuSbxP2aL/vu0
         Tee6cpCYNjq7YjUNdcat/QSuSZZxacHSVSWLc5C5jxyk6eM63+t17TM3V2NuNPOqzhdY
         G9cjTE9L3BXNj2wVjecf5LaihQRJ4WqL3/Z7t4XcLp4wJbKPpqUdrWs6tdlT2tcpCsQm
         HGlohSiQshj59//OETyIWJhuav4x6ypxj1xpOsubUrmCK3QxpEB9hjO2YMDw20Eg2Gks
         m/v480i+rxv6k59Rn9XYwXrPF5P9RO3tl3SlbX002q6Am2cWlrl5dKYFCLp99euLDwuU
         UjJw==
X-Forwarded-Encrypted: i=1; AL+hErGNMI/cvpwU1+QqPipxR9L+aWZrww2mYWkp/O9BbEylpDhVo791CG/SL10OwGFI6tgXIEjGRG4=@lists.infradead.org
X-Gm-Message-State: APuU4Z9ruYmuvtzLT9cg39ZVZDwjfJzOjqz9ZjZljb4Sz7BGXz1MX3jU
	CBUMwuPUhcjcPadshCIQtx9jRgSasd1BlnWQICo6Ar05X+l1Wp3KfymX5BhbXSrD4KXRoDu2uI5
	ssR6INJl52OCBkJ0VEckclR7UByNBaQ5Uk7uWMPBAeggtyLf9tt+n6hTjyP3/6m5O
X-Gm-Gg: AZFdTZf3dCB2lLp2PpBIqeHw8L0KRRvs006mB/uxYVhxQ6I79VcB3SP1RMivqb65wXc
	LOIenJLQuAPmpJoOTG9GdRvLaiVBMoqglUM1AgXbi1HBaSApIHyrIZOhydWy7VjBo25MBqBI3hb
	1s0ydmkXTKKsQhwRQosq5ERam9en5P62J4OsY0TpRHXCaaty1rH4a+hEIX8PuqCR3G9DJG61ugj
	yuxXmw94IncuSHRM1jOvNAeqw6Glr5AMTsCl/NXWy6vItVvKQBfju7ez54Il2qLYd8LMbkhtSxF
	Ms2R61Z9DsydCgPEYqicd8+CCGF7RSRAXog8tKwMXQOxCq2w7tBM/cq6XkMjBq+Mp175C6eXyKB
	NxePA6ENaQYSCrodH6kgX2qvgegg00ZNqA8SWSVnFjqFDsPC6W5sI5VoDZYJDfsQOyukJMcGT9m
	l+akrW1PTSW7T+v/oAiw==
X-Received: by 2002:a05:6820:1692:b0:71b:845a:3383 with SMTP id 006d021491bc7-71c29a3eb7cmr1263539eaf.52.1796791815365;
        Tue, 08 Dec 2026 20:50:15 -0800 (PST)
X-Received: by 2002:a05:6820:1692:b0:71b:845a:3383 with SMTP id 006d021491bc7-71c29a3eb7cmr1263531eaf.52.1796791814914;
        Tue, 08 Dec 2026 20:50:14 -0800 (PST)
Received: from hu-yuzha-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d969a15sm1222978a34.17.2026.12.08.20.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:50:14 -0800 (PST)
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 20:50:12 -0800
Subject: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAPeGGsC/x3MMQ6DMAxA0asgz1hKLJWSXqViCIlbvJgohhYJc
 fdGHd/w/wnGVdjg0Z1Q+SMmqzb4voO0RH0zSm4GcjR4ciN+kw73m0PbrbBmLPuMOcyeAsWQ2EM
 rS+WXHP/rE+K2oPKxwXRdP2kRLD1vAAAA
X-Change-ID: 20261208-wcn6750-suspend-pub-d9b1292a9ce1
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        "Yu Zhang (Yuriy)" <yu.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791813; l=5595;
 i=yu.zhang@oss.qualcomm.com; s=20250722; h=from:subject:message-id;
 bh=1zXIZKE8awYEWcXoZyBYMmx+2qJijbx6ouD83gDM/B8=;
 b=r1K3nc/vcINKRcHjAQUceDkxMOQtLjEXe74ILBAw/s4fPcM9M9v0M+YuK0roaIQtB0Fs4C0zr
 2BkaXEo+p7HBc6AZeiN7qrMcxD25LwahRgrtEMM4O1T1WlT70BtXPAD
X-Developer-Key: i=yu.zhang@oss.qualcomm.com; a=ed25519;
 pk=M9igDIvvzmK9AGkBaNB9CmMYqCS2v509W3JnmgOP4wo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX8RS6NxHM2Om+
 7ZrYBi4IGqDEZR53WHRA5TfcbzpKJa5g8EL5w0EYNrvy3li7lOr3xBtM1RqkbUjVuXZnElyKxEB
 RNutrQpMTEjl+LujOKEqOowMw2/k8rjp6eAkqMdy8Xp+KBZTnj+LTEB4OhRrfD1ndhz1DLe4BFF
 ewfkKLQexjcSG1FZZR/RG9XKD+KInLCE0S0EsTKnCFW1HOySl4tLHFmLyucseTYNEI4Sao2OPne
 B/cCEYglw0e9LTZ7/nLO8MCoHzJmn4kpEsCuwK5qOn6ld9MmDxmMm4G2RLMNDNEc+iMNbvwlmTi
 sQD/Tfm7ITdQHRDNkxfb+uwwvJ8IAkkpk/eN98BCImB2lTaT0UsLwMo4TMGvnUm5sLT+krmCsRb
 rlYXl52WACcy49pIBSDkHFhn8oyQg7NhU50OR6k8vaiu3Cno19D9W7uDqQiiRLGL34gHBJtTs67
 ILzErzPJ5s0WJaHaqWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX7ojSWHLSbVKt
 lJZDm9tyf4m5hPY+b+OmD16c6ebJcQbNd3pWjhrlW8t34lBuufZUCYnvQgBLtq6ruffkdQD2WMp
 5s7WTGyVfUrNIi32OiHutHrprYoDZ8Y=
X-Proofpoint-ORIG-GUID: yQ0s8xB0wM6kAFITANjPcDsoB3_Fm39Z
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18de08 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bnrsWV66QYz36EnaengA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-GUID: yQ0s8xB0wM6kAFITANjPcDsoB3_Fm39Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1011 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_205017_998072_82C287E6 
X-CRM114-Status: GOOD (  21.47  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCN6750 does not support system suspend in ath11k, which blocks system
suspend on platforms using it.

Enable suspend support for WCN6750 and add AHB suspend and resume
callbacks. Use the WoW policy, selected from smp2p_wow_exit as
devicetree platforms provide no DMI data for the quirk table, so that
suspend goes through the existing firmware WoW and AHB SMP2P sleep
handshake.

As this path is now also used without WoWLAN, stop returning -EPERM from
ath11k_ahb_hif_suspend() and ath11k_ahb_hif_resume() when device wakeup
is disabled, and only arm the wake IRQ when it is enabled.

Non-WoW suspend is not supported on this chip for now. With the default
policy, ath11k_core_resume_default() waits for restart_completed inside
the resume callback, but after the firmware is powered down only
ath11k_core_restart(), queued on QMI FW_INIT_DONE, completes it. The
firmware only comes up through rproc_boot() after the callback is
already waiting, so the wait times out.

Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1

Signed-off-by: Yu Zhang (Yuriy) <yu.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/ahb.c  | 67 +++++++++++++++++++++++++++-------
 drivers/net/wireless/ath/ath11k/core.c |  5 ++-
 2 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c5e98823e9fe51fd717698ca7257..3edd4bcf7c5ae32ecab65242e9bd8d06d356afa5 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -723,19 +723,19 @@ static int ath11k_ahb_map_service_to_pipe(struct ath11k_base *ab, u16 service_id
 static int ath11k_ahb_hif_suspend(struct ath11k_base *ab)
 {
 	struct ath11k_ahb *ab_ahb = ath11k_ahb_priv(ab);
+	bool may_wakeup = device_may_wakeup(ab->dev);
 	u32 wake_irq;
 	u32 value = 0;
 	int ret;
 
-	if (!device_may_wakeup(ab->dev))
-		return -EPERM;
-
 	wake_irq = ab->irq_num[ATH11K_PCI_IRQ_CE0_OFFSET + ATH11K_PCI_CE_WAKE_IRQ];
 
-	ret = enable_irq_wake(wake_irq);
-	if (ret) {
-		ath11k_err(ab, "failed to enable wakeup irq :%d\n", ret);
-		return ret;
+	if (may_wakeup) {
+		ret = enable_irq_wake(wake_irq);
+		if (ret) {
+			ath11k_err(ab, "failed to enable wakeup irq: %d\n", ret);
+			return ret;
+		}
 	}
 
 	value = u32_encode_bits(ab_ahb->smp2p_info.seq_no++,
@@ -747,6 +747,8 @@ static int ath11k_ahb_hif_suspend(struct ath11k_base *ab)
 					  ATH11K_AHB_SMP2P_SMEM_VALUE_MASK, value);
 	if (ret) {
 		ath11k_err(ab, "failed to send smp2p power save enter cmd :%d\n", ret);
+		if (may_wakeup)
+			disable_irq_wake(wake_irq);
 		return ret;
 	}
 
@@ -762,15 +764,14 @@ static int ath11k_ahb_hif_resume(struct ath11k_base *ab)
 	u32 value = 0;
 	int ret;
 
-	if (!device_may_wakeup(ab->dev))
-		return -EPERM;
-
 	wake_irq = ab->irq_num[ATH11K_PCI_IRQ_CE0_OFFSET + ATH11K_PCI_CE_WAKE_IRQ];
 
-	ret = disable_irq_wake(wake_irq);
-	if (ret) {
-		ath11k_err(ab, "failed to disable wakeup irq: %d\n", ret);
-		return ret;
+	if (device_may_wakeup(ab->dev)) {
+		ret = disable_irq_wake(wake_irq);
+		if (ret) {
+			ath11k_err(ab, "failed to disable wakeup irq: %d\n", ret);
+			return ret;
+		}
 	}
 
 	reinit_completion(&ab->wow.wakeup_completed);
@@ -1340,10 +1341,48 @@ static void ath11k_ahb_shutdown(struct platform_device *pdev)
 	ath11k_ahb_free_resources(ab);
 }
 
+static __maybe_unused int ath11k_ahb_pm_suspend(struct device *dev)
+{
+	struct ath11k_base *ab = dev_get_drvdata(dev);
+	int ret;
+
+	if (!ab->hw_params.supports_suspend)
+		return 0;
+
+	ret = ath11k_core_suspend(ab);
+	if (ret)
+		ath11k_warn(ab, "failed to suspend core: %d\n", ret);
+
+	return 0;
+}
+
+static __maybe_unused int ath11k_ahb_pm_resume(struct device *dev)
+{
+	struct ath11k_base *ab = dev_get_drvdata(dev);
+	int ret;
+
+	if (!ab->hw_params.supports_suspend)
+		return 0;
+
+	ret = ath11k_core_resume(ab);
+	if (ret)
+		ath11k_warn(ab, "failed to resume core: %d\n", ret);
+
+	return ret;
+}
+
+static const struct dev_pm_ops __maybe_unused ath11k_ahb_pm_ops = {
+	.suspend = ath11k_ahb_pm_suspend,
+	.resume = ath11k_ahb_pm_resume,
+};
+
 static struct platform_driver ath11k_ahb_driver = {
 	.driver = {
 		.name = "ath11k",
 		.of_match_table = ath11k_ahb_of_match,
+#ifdef CONFIG_PM
+		.pm = &ath11k_ahb_pm_ops,
+#endif
 	},
 	.probe = ath11k_ahb_probe,
 	.remove = ath11k_ahb_remove,
diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43dc9cca00c3e91d47734e7d07e6f..3325d568e7f8faa9b97bdb64c9aedcc0680a0963 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -625,7 +625,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.fw_mem_mode = 0,
 		.num_vdevs = 3,
 		.num_peers = 512,
-		.supports_suspend = false,
+		.supports_suspend = true,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9074),
 		.supports_regdb = true,
 		.fix_l1ss = false,
@@ -2688,6 +2688,9 @@ int ath11k_core_init(struct ath11k_base *ab)
 	dmi_id = dmi_first_match(ath11k_pm_quirk_table);
 	if (dmi_id)
 		ab->pm_policy = (kernel_ulong_t)dmi_id->driver_data;
+	/* Non-WoW suspend is not supported on these devices for now. */
+	else if (ab->hw_params.smp2p_wow_exit)
+		ab->pm_policy = ATH11K_PM_WOW;
 	else
 		ab->pm_policy = ATH11K_PM_DEFAULT;
 

---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261208-wcn6750-suspend-pub-d9b1292a9ce1


