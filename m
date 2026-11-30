Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B9A606A31C
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 04:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhK7n7lJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyoGlInX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LkE/6SAvotOfEFN/4B4taEH1z77159ijvFsVz8l7pzM=; b=EhK7n7lJlX4HbiD9LZJswrRVKY
	mL6gbaCMoOlrpHtshp9+JXBURG1nbYqMUI9Pddc6tHrvV8x7k9SSJ1DZ/Nd+CU3xqSsJ8ZV6iLWeB
	wgu36hMx+IVsjd+BgIqoGfao0kB4sXMOQx+zOeAwSsJYY3Be9Gl1wt7xzzrHq6CCoICLUOL+aqpcb
	zmrBHEQ+Ao8XpLu+UePjxAKOvaKhF2eVDCkqiGTRjJzuhzlnaXCAWpw2r05JnDOY+09YSTUT4bGja
	I2k07UHLQhrfpzfdWpfQ4Hr/vKEFO/DuEwWZPqsmDLDePDRgBQuKVf744TutAgWJtXVnqxDPpRSlN
	eJ0E0oJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtP8-00000003EO1-34hW;
	Mon, 30 Nov 2026 04:54:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtP6-00000003EN2-0wdi
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 04:54:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA6C1612EF;
	Mon, 30 Nov 2026 04:54:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796014455;
	b=LIsXg2oyYnnVWoFgQhf6w6B4I4gOw4oE8L9cWKav9UuAa4wxamhF8YPmXJSBv/rpk4Ix
	 fiqLCVyInHKEdLkO5k5K+8b3phc5zZRj3jw17X1y7ZvaJXMl4vPI8bMA/ZM9Opbp7PdeE
	 vwvz/T6VZbpvmuLJdDuNi4ohrIpd7YP0EWNapU0vEPgHStMHeMvPnhHsYyIrYUah9/Qcu
	 fm8yaKD7fjUWHPa2xSTWjTCV0aZRA97S8nFp4PYRGn9Z8En1K+JsEifodcC0UnauUIaWg
	 6V5/ENbOOGmn1VFtOH+lQRv2GdomCbEcfDQfEZASGthVYxgm2bfNeCC/5dxQtVsWo/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796014455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LkE/6SAvotOfEFN/4B4taEH1z77159ijvFsVz8l7pzM=;
	b=nvqkOVH9WEr/aXtNLofe96pYyO7SPajnJ7nrlYerBk8F6wxnLQX0QT0rw1fsfC6LgCPl
	 BrQ+6epkLp6YiwgG/HWGnZvXeDN1naRebNYqqsXrH4HeeGYa4LFrUuIi+1ON2zbQTXNtt
	 qoY0Tx2X1+qdKBsnx2vZeb9VTEkrScBkRP+B7NPow29cL9Qkdt5f2lDua0TgzUorfqr8c
	 +ABT3C9Q41zHEbUvIPy8WWQkKQ6JGQ1YSeMyLWpaMv7YFOfvit5bAzisfmje6yWr1o4wo
	 4bS9I1Wv1Act3vHZAIrH4n4gVeQdEk0XOLw0LqIsAj8PJ/yIBqZcICv/hFQgbLecCfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41A2F1F00896;
	Mon, 30 Nov 2026 04:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014455;
	bh=LkE/6SAvotOfEFN/4B4taEH1z77159ijvFsVz8l7pzM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KyoGlInXtWJW4mw8cjG7llE1a/5OWV2o+Gu/PCkTz2cRk4LIOHmXyi64xJHQse0o0
	 776sxp7uJ1TjvR/YAVkwkoH2bKCCfCj0cRVUNoqeywlO/oEGPOk49MR5AugKNqZaSA
	 RswyaBq7a6wpGLUEa8zQjDcflIFTLUEORWqmycREDhFJNgQ5OZbTmwJ9G8g6+bINhK
	 BroD6gbaU8NRvUimF4JNJepC7RzCcaqX5rglNrSBOvmvbv/+acN7GNhUO/SlHmGptz
	 /oPPMkb+1t52RKozMySkzXLWuwL5MTrd2QjG6HeMr4wcYG4g5DCb9tzmGChrBzOQVT
	 4ArnBkUHMXrow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1B164E6A6;
	Mon, 30 Nov 2026 04:54:02 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 22:54:03 -0600
Subject: [PATCH ath-next] wifi: ath11k: don't send the probe request OUI to
 IPQ6018
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-b4-ath11k-ipq6018-prob-req-oui-v1-1-95dd9cb03a7b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGoBDWsC/yWNQQ6CMBBFr0Jm7SRMRSxehbigdZTRpC1tISSEu
 1N1+fLy398gcRROcKs2iLxIEu8K0KkCOw7uxSiPwqBq1RKpDk2DQx6JPihhamvSGKI3GHlCPwv
 q7sqWWJ9Vc4ESCZGfsv4OeihDdLxmuP9Nms2bbf72Yd8P2bhycowAAAA=
X-Change-ID: 20261129-b4-ath11k-ipq6018-prob-req-oui-897ec1e83245
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796014442; l=4461;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=f79M9IB8RX4xODFQepyFMslWviz373zQRLfMdp1I27s=;
 b=YyoSghdYxfB6q7LFN+v4lxhYsjvukeYykxkf0scS0HL2g/q4NNY5408/0FIfM8JqJQ3OkCbfd
 iWDSs12xihkDvm90JAHlGOEXwF4g2qAuwNQw2mj5dzscOeZx/feL3bX
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

IPQ6018 firmware WLAN.HK.2.7.0.1-02409, the build in linux-firmware,
asserts when an AP vdev is deleted after the chip's other radio was
started while that vdev existed. Every Wi-Fi reload does both, so with
this firmware a reload can take the radios down. The q6 reports a
fatal error in the thread of the radio being torn down, always at
the same PC, and recovery asserts again:

  qcom-wcss-secure-pil cd00000.remoteproc: fatal error received:
  Thread ID      : 0x00000069  Thread name    : WLAN RT0  Process ID     : 0
  PC : 0x4acdd5cc

On an Arista W-318 it asserted at 8 of 11 AP teardowns, with the
board's own board data and with Qualcomm's, and on an Arista C-200 at
the first one.

It does not happen when the driver leaves out the
WMI_SCAN_PROB_REQ_OUI command it sends at every radio start. Without
that command the same firmware went through 17 AP teardowns on the
W-318 with no assert, 11 of them in the condition above, and with this
change 10 each on a W-318 and a C-200, 7 of them in that condition.
WLAN.HK.2.5.0.1-03982 takes the command without trouble.

The command sets the OUI of probe requests sent from a random address,
which only a station's scans use. Don't send it to IPQ6018, and don't
advertise random address scans there.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: IPQ6018 hw1.0 AHB WLAN.HK.2.7.0.1-02409-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on Arista W-318 and C-200 APs (IPQ6018) running OpenWrt, when
moving them from WLAN.HK.2.5.0.1-03982 to 2.7.0.1-02409. Tested on
both boards with Linux 6.18 and ath11k from backports 7.2 carrying the
same change; the W-318 and C-200 have run it on 02409 since. On
ath-next the patch is compile-tested only.

A question for Qualcomm: is this assert known, and is it fixed in a
later IPQ6018 build? If it is, the flag can go once linux-firmware
carries that build.
---
 drivers/net/wireless/ath/ath11k/core.c | 1 +
 drivers/net/wireless/ath/ath11k/hw.h   | 2 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 6 ++++--
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..0511b559ea201 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -214,6 +214,7 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.cfr_support = false,
 		.cfr_num_stream_bufs = 0,
 		.cfr_stream_buf_size = 0,
+		.scan_prob_req_oui_broken = true,
 	},
 	{
 		.name = "qca6390 hw2.0",
diff --git a/drivers/net/wireless/ath/ath11k/hw.h b/drivers/net/wireless/ath/ath11k/hw.h
index 4996536fbd14f..f52b3808b494d 100644
--- a/drivers/net/wireless/ath/ath11k/hw.h
+++ b/drivers/net/wireless/ath/ath11k/hw.h
@@ -231,6 +231,8 @@ struct ath11k_hw_params {
 	bool cfr_support;
 	u32 cfr_num_stream_bufs;
 	u32 cfr_stream_buf_size;
+	/* the firmware mishandles WMI_SCAN_PROB_REQ_OUI: don't send it */
+	bool scan_prob_req_oui_broken;
 };
 
 struct ath11k_hw_ops {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..2c227a155dab7 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6671,7 +6671,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		goto err;
 	}
 
-	if (test_bit(WMI_TLV_SERVICE_SPOOF_MAC_SUPPORT, ar->wmi->wmi_ab->svc_map)) {
+	if (test_bit(WMI_TLV_SERVICE_SPOOF_MAC_SUPPORT, ar->wmi->wmi_ab->svc_map) &&
+	    !ab->hw_params.scan_prob_req_oui_broken) {
 		ret = ath11k_wmi_scan_prob_req_oui(ar, ar->mac_addr);
 		if (ret) {
 			ath11k_err(ab, "failed to set prob req oui: %i\n", ret);
@@ -10568,7 +10569,8 @@ static int __ath11k_mac_register(struct ath11k *ar)
 
 	ar->hw->wiphy->max_ap_assoc_sta = ar->max_num_stations;
 
-	if (test_bit(WMI_TLV_SERVICE_SPOOF_MAC_SUPPORT, ar->wmi->wmi_ab->svc_map)) {
+	if (test_bit(WMI_TLV_SERVICE_SPOOF_MAC_SUPPORT, ar->wmi->wmi_ab->svc_map) &&
+	    !ar->ab->hw_params.scan_prob_req_oui_broken) {
 		ar->hw->wiphy->features |=
 			NL80211_FEATURE_SCAN_RANDOM_MAC_ADDR;
 	}

---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20261129-b4-ath11k-ipq6018-prob-req-oui-897ec1e83245

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



