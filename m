Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D7D606A320
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 03:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZylBw2N;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDozPbTW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ToNg65h3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=; b=uZylBw2NWDwR8P
	yWrTJcnkMetT5k7/2WK1a4I23Nf0wse1njbSyp25Rx7r0J1Qg9rikFXHl6Rqs1Bk5azUuGXKJygNm
	jXBC2XOxjQypDYZ1SIygglkjdnrOPEtjQJiljY2gcuow6jDxYD+1/Fz0JTtBd/UId7xCcaq32Hlkr
	Hw1mbKHeUTVu+SBS4DQoYABbAPCBLfzJCEI85tk73jYQAVoX3CI/0KZ/0JXc0vs6foxqG5YR+LACt
	C6a+I+5B3GqNU3r0G3JX65OsdCJ9wf/6lxm5yCWS56VIp829bcA6X0Ui5mrLhf3eTG3Aw/AmDYuPw
	SBc8zeBNnKW7NhaqKwig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1oe-0000000FbY7-3s5p;
	Thu, 17 Dec 2026 03:06:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1ob-0000000FbW8-3QLO
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 03:05:59 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH35ecG2332041
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=26CPZXx/eM2
	byzyVq3ydysFqOyjIah9i3juQyWRXzpE=; b=DDozPbTW2QT5OEZIT+/iq9eALsT
	uJ7pyW+n/WlwqRcvcEu15IEMN6NNJldSt9wfjG7q1U1lPnheDOQzdEvzVBxtYr0W
	v94gBcH8pZPa1ILj9KM2GauM1XQJMCHi87GOmFCEu+1iS6ifNyP80kNaPJHduRrm
	aSqUmg0ap408AmB0sQ/gRACF1uPTiAqD1hMsdXRPvJ1foBFHsPqsDC01HQeOtrk8
	RdS/tVZ5z6BYoLGFHiXJgQ482VEqqDkLvTXkAdsph6ZQ2Ks8jz/wZT875CnSb1M7
	+tPyCRieEDsrdCiextZfHkMvn/LdL1VkPmOsIK4TF5XTb2Tj0e/N0BjM42w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgg01h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so336621a91.1
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 19:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476755; x=1798081555; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=ToNg65h34ArL/uvUTWa0TraiQpa+UC7xqIJrn7IdN4aja9vWii2pbDo8yycQHuIaHA
         6ID5iHbYDhfN1IYPcB90S9LilN8vOlgZQKoItk6WPzFLi3K8BhlMU4kdzzvUC5H7hQtd
         hz6nAXp5xWf9frQD0Lg4qni3GGn/wQJcaWGCRTNMg0tgr9/29386y1XzEp+D6EfvXB36
         iYNQmVRqEP+CG/Z6/Bspu5tZm4JZvfn3n2nbDYMr0Pk6Z7JAvy0rhwqAWpjorzDzfPPH
         KoCH9Tjg2QFlQexBveqAesn0LEK/Un4usFbtFvKig+SnHsksSTvwzXiST+YWGVzuXdBd
         UAAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476755; x=1798081555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=Y68xt3myfNPBxocAF3HpvbBXLwIynDwYWCVGjClkjBipLNXEY0+7dOLgZUF1CIDsKX
         kVgLvoxUmaRrT0V+Mk2VgXGyj7wU/t+FyQOnUhRzsgzmK9LYv9kke8H2bkDLJhdu4X67
         MBCCLg47v+pSK1VWrKiN17EIC2Mh7zN6reR08U8COA1Vttberq6i8APWtf8V5DL5JHVY
         sqMiR2T+aFcbHTMFvKWvNS7MwsHWjG6fDOI5AezipqH3z0fbExksZcpRNy/MHgSD67yv
         9pLJCKIYNLta5RqURXQOvsjMAmKW6+8C+fq4h2k2aYrmTwqkojYy9cgh34js1XeE5UdV
         gGww==
X-Gm-Message-State: AB4q+uFGiCVw3S6qkO3nOcKbDpz19ms7wSjmXjZ6+3pjOKRCnoPJjaYZ
	Lu5ueNOM5b4y6lsn3OGc0RUKGRlHwmHK5QHBegJWFpMfBhoY5Zc8Bt5WXupnwkuLXv7Urvbr8Yo
	N1ypCTIaaESGZb/v3TqH3BtwHHqqluOuVPvpXl/gAubAwc/TW6NNzwU/iZAukERxG
X-Gm-Gg: AZFdTZcBjxzLXwDcBLs4uGZQsvAww39aEVrQhA/GClXbpgWZ0tJRoqxigWNw314kNTw
	6PD1T+0/3V+Kcfb6w5eb0FGyC0reAQqFfBDtftHJ3aYHqvHkckAMwKbYJGnPsrAHK07wya6IsPa
	o8cNpvJ5Ix2LexWd7+P9wR013iDoP367KT3szqVgG6tTbIkQj879o+QzqjEUU7SmncJlNc+AnKl
	Lgd0+Tnv4EtfWMbbF4d4MnQ8qBhygyrWHCqEuASowKe81CXrl8v1LYZgh1898DwcOhA04hxYPPU
	lqEwRZzRP6rwtunPmBtyx3vS1UTYgXy7VtZlxvV+nsWeHPkbeAvr4e4QAbstCY6t9xAp+Yzo/o0
	DwXVCau7xq6Q0CavmvxHQj67f+w3U2sTcCL4t2GBS5t0lYoMT3HfyVyYxWHkHTue8ieuvkFE7gC
	iR7b6dRnuqR7g=
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310832a91.7.1797476755234;
        Wed, 16 Dec 2026 19:05:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310807a91.7.1797476754685;
        Wed, 16 Dec 2026 19:05:54 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:53 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 2/2] wifi: ath11k: fix IRQ imbalance when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:38 +0800
Message-ID: <20261217030538.2426787-3-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
References: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: SutiVKlYmsqSNp-S05l25JISbV8TAyf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX1ASMATh9B+s/
 RqLxkQ+55Z/glHAZboOFgfzFbSnKKWQgxE5vG9ibNUGDzQ+BNmTCNNASQiStzXon1RwgbSrHtbb
 GJzuzuz58b89zKOk3wof7Cb3NtzW2+XV7N1hqQgAKirjUrzoa/Uq8vGI+irTeCvH2vNB89TQc7N
 d+158GFWC8GPLnmObkal9BzRsZWgM+DrgY8QZMfGR2wTvKOOVlXYKBaV9UMI44gbbu6BgptV7Gf
 ZJytMJ4wNTsxlY8/qwN9wwQHipdbhs74KJipVdRieIulhG+FM61Ee4p/P5gKVpneiY4UITJgsSY
 /M5U4lbXN1o1lxAYj/hjyP3w+8SQhmMODXpscENx9EPEGe/1KYaXlZi42P0PlPcT9UoP7YHssKs
 vbiROkWuuMQQKgq2hU8uL2uyG/JyVpGqZqt7RU8Y1wTxzrEwHNqpaFbM0dNobF/OsiLvxxmLU4T
 HyHnWJRg27zoRPyeTDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX9c1ItnmLnrf0
 HmK4K7/fl3bsGCNdeZkbQhci/WGYXBNZyrw96I6gymoOJPgGwX5XVBnM62pii+TaUuLPSQlzmxz
 W4637qmVvMqSntczAg6l6iQAWd7bfgY=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b235194 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-kTEiRAIVPYMpQclB0EA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: SutiVKlYmsqSNp-S05l25JISbV8TAyf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1011 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_190558_464890_B7E92079 
X-CRM114-Status: GOOD (  14.84  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_wow_op_suspend() disables the CE and DP IRQs, but
ath11k_wow_op_resume() enables them again only if ath11k_hif_resume()
succeeds. It fails when the firmware went into error state while the
device was suspended:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

The IRQs then stay disabled and the crash recovery disables them once
more in ath11k_core_reconfigure_on_crash(). Restarting the device
enables them only once. The per-line CE and DP IRQ helpers only change
the IRQ disable depth when multiple MSI vectors are used, as on this
device, so the CE and DP IRQs remain masked and the recovery fails:

  failed to receive control response completion, polling..
  failed to connect to HTT: -110
  failed to reconfigure driver on crash recovery

The next system suspend then crashes:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Call trace:
   ath11k_hal_srng_access_begin+0x14/0x68 [ath11k]
   ath11k_dp_rx_process_mon_rings+0xa0/0x4b0 [ath11k]
   ath11k_dp_rx_pktlog_stop+0x6c/0x140 [ath11k]
   ath11k_core_suspend+0x54/0x220 [ath11k]

Enable the IRQs before ath11k_hif_resume() so that they are enabled
regardless of the result, and disable them after ath11k_hif_suspend()
succeeded to keep the pair symmetric. This also keeps them enabled when
ath11k_hif_suspend() fails. ath11k_wow_op_resume() is only called after
ath11k_wow_op_suspend() succeeded, so this always pairs with the disable.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index 1cde779bb34d..15643833bf5d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -746,15 +746,15 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_ce_stop_shadow_timers(ar->ab);
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
-	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
-
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to suspend hif: %d\n", ret);
 		goto wakeup;
 	}
 
+	ath11k_hif_irq_disable(ar->ab);
+	ath11k_hif_ce_irq_disable(ar->ab);
+
 	goto exit;
 
 wakeup:
@@ -784,15 +784,16 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 
 	mutex_lock(&ar->conf_mutex);
 
+	/* undo the disable in ath11k_wow_op_suspend() */
+	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_irq_enable(ar->ab);
+
 	ret = ath11k_hif_resume(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to resume hif: %d\n", ret);
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
-	ath11k_hif_irq_enable(ar->ab);
-
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to start rx pktlog from wow: %d\n", ret);
-- 
2.43.0


