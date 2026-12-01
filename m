Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3326606A31A
	for <ath11k@archiver.kernel.org>; Tue,  1 Dec 2026 02:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCS3fuFN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZDjzOQkE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVXX7+F4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=; b=LCS3fuFNQLACIX
	yfuFubefJv6GPcyd7uLIOT6KPggCp5D11B/u1QiNgodG6TCR6QlwmLLmEIYoLhqXpJaZ9OiR77LOp
	rnqKyJbPUcpCiajKKJY0Bu8k3utuu4WQ2VL+fhYa08q5cdF0E3mqv8h9XJ1PNerOUINWytIE10wRD
	pw8e2YFqfWa/c47Wv0Is4Evhzr/CxkOTI4xZTWDXIDS/BkNpSpAosYAgLf4AvyyHeUspp2/zMPVvI
	OvHSkvRAfby2nbxZQ0DFOtV6lC+7QExY0741SL95PT4zhe39ZiOzyBMfHZ9GLWYV3PdfeywKW5JG9
	txArB29dYuZjpTWJRzxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbP-00000006KP4-2VDB;
	Tue, 01 Dec 2026 02:28:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbO-00000006KOH-2jqI
	for ath11k@bombadil.infradead.org;
	Tue, 01 Dec 2026 02:28:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=; b=ZDjzOQkEEgL89GIE34VrXmls5a
	LKhwlOd7GpBjb/Z45yCLvYvwEIP/6+p3oqzfiY0Egy54YbS6TBThcvX+3KDxCwGgc1q8uGu+NZHpv
	tcs0E0t8o/NqFDKTpwU7FX2QLLF9Uxm8uhTantwIkxeibKubcky8sDZvbEuyPZoWJWbnk63EZw1Ls
	G4GWZL9+72OUP8u4nU5TYVyR01ki4QCLGsqI4cbyshBnxANW9PNrxGJlzmhTOV50AH+KmA3uADCI/
	1MckWBx3qHruTsWxM85z2exmXsYgkXcnyC9toE3bBmeBjvIejT3dVEiOQh/47+oTZfHXrmG6G7kLM
	3AiRDWuA==;
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDbE-0000000AZ6r-35q4
	for ath11k@lists.infradead.org;
	Tue, 01 Dec 2026 02:28:17 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38699cf08dfso15427068eec.1
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 18:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092085; x=1796696885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=;
        b=NVXX7+F4WqAfGvUVmYzquUrtSVH1TnsX99pB6/i3z+FtoKWM/4BQnP0GockfsbkKat
         LQ2dGaLJRICtipgxLncFGz/9Qngnjds0+P1fPs7qguuv2LrJ7Cf5FhjQe0qHmj2bS1zv
         hJ7X716QWpsluHJiivIihdTSazYKbAhIheJja34BB8L7BPoZYE7BXpB8TztUPsDDf63q
         NYUXrzMfrZo5V/rdjjKXsatA/AzrEd+AZiLmQT6WVc5U7Epbm6N6BhpLftl1NElHUWOo
         FzkgyMpq06LqtOu1Z4QHyFY/qZaCm5agqzikh6TgUimuHrdqIxppmAYa13aWH6PrOU64
         BEqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092085; x=1796696885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=;
        b=J04i7g3rXlpIWlxYh4q/tl3udy86VmDPLCDRP9BuZZq3UjIWNvWZzOpBe30DTjgK+Q
         jI0B7XdU0ffYo70FjLrf5Ug3ATzSQn1Z1uhgTRtXG5GLirxDf+lBdT8D9TlZJ3vlKbiu
         mn2V8pnXT0YM40h+Y320mMKGp0KMi+g4vvY2ez6o088mt0fCFR+SK2UxvxtVG8OWi/vH
         HC8rnqUzAbkhI7TS9C+xSpP+qagJzNqUxe+XDiswaI0De+Cx9q5b0IadsKLUdXWohopJ
         0UVYB/m+RBZ06wAYO7547V0Ujy57vH6pMoTxHDo/voOQusVpPX9xezpBFYUgp/CbD7v8
         2kiQ==
X-Forwarded-Encrypted: i=1; AL+hErE4VTSxJEG8sh6d6N1zmdSmmldD2m0LoIVaeC1ZUoU1KHO/lKRRGIilorU+ZhDKCKIkHuEfxoA=@lists.infradead.org
X-Gm-Message-State: APuU4Z+WsA2eZ3oHKAlTw3yoOxlUrkqr6KLujGZdEKJT4PscANd3YdkJ
	ATS2Ab4i69GkhKVaf6Kvgum0R9qndOH2R1AHempSZ8A/hGvnrwLRtoVJ
X-Gm-Gg: AZFdTZf7D04bOgEuT8BWK40g7kQjeoudi42VZaCuEfoYILqCpolTMORJEQ3X+/uf0wt
	zYNCOb9KUTO3cSjkFIe6epedXysHtkmeW421hsVMdfW61rH1d6ld10k4UqKGXxsbSYQAI67Tr0u
	FdUhL8gy26BDg0b6KKzn+VJXWK8tVzrGY842DhvxKKorScVhj4ZQ/WdvGhFZpn93hyUS6UOCvRd
	E/l2KCJ/oH1gojmjqLbeN0uaPJDXRwoc8eATezom7AuPN6P51nxs/gi44ezewaUHGYg+CGtAZYZ
	FqkMeGy0KcIJa72Rco0IAOVuZk/OUjbXh5IfOMItfP80vNkyDZ0xXVZupy14CX3hIj1B+/6fhjR
	3JpKH4vL5Zxfjq6fYPCj5ak5ybLhg4KP59SrtA5TtN5+UBFnNWekWHbd7lzD4TZ69o1KSfPHdLh
	tINHJOrScaLryAooiKqVTAG6OHCVqytNbR3GhYmCj3ZrYHWJpEHRZ4qN7NH8i5ozROsclokNeuq
	35kQUo6YnBxHHhMmjGvI+ZdJIa4k4x7to33Wt0/VIm1/7sOfS0srZ3UjaZtkMDnVoenyB6PYnYZ
	YtvObZ45dw/86ApRI1D8FUaSV/lQAxpE+0ruCx5R4rXDkEg=
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr24040463c88.7.1796092085345;
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116478427eec.24.2026.11.30.18.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.1.y 1/2] wifi: ath11k: fix ack signal strength calculation
Date: Mon, 30 Nov 2026 18:27:58 -0800
Message-Id: <120adc4b116530d8b23af0b6708337d08bac05c7.1795996801.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996801.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996801.git.henryzhang62@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022814_006739_B8169014 
X-CRM114-Status: GOOD (  14.99  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit 94f228ac4f5b8c22f83865e51d3346c2d44d370d upstream.

Currently, the calculation of ack signal strength is incorrect.

This is because before calculating the ack signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm. If the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Besides, the value of ack_rssi passed by firmware to ath11k should be a
signed number, so change its type to s8.

After that, "iw wlan0 station dump" show the correct ack signal strength.

Such as:
root@CDCCSTEX0799733-LIN:~# iw wlp88s0 station dump
Station 00:03:7f:12:df:df (on wlp88s0)
        inactive time:  75 ms
        rx bytes:       11599
        rx packets:     99
        tx bytes:       9029
        tx packets:     81
        tx retries:     4
        tx failed:      0
        rx drop misc:   2
        signal:         -16 dBm
        signal avg:     -24 dBm
        tx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        tx duration:    9230 us
        rx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        rx duration:    7201 us
        last ack signal:-23 dBm
        avg ack signal: -22 dBm

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.30
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.7.0.1-01744-QCAHKSWPL_SILICONZ-1

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240611022550.59078-1-quic_lingbok@quicinc.com
[ Backport to 6.1.y: leave out the Copyright line change in dp_tx.h,
  as the Copyright lines of 6.1.y differ. ]
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  2 +-
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cd2448861..48f362736 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -353,8 +353,12 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	if (ts->acked) {
 		if (!(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 			info->flags |= IEEE80211_TX_STAT_ACK;
-			info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-						  ts->ack_rssi;
+			info->status.ack_signal = ts->ack_rssi;
+
+			if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+				      ab->wmi_ab.svc_map))
+				info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 			info->status.flags |=
 				IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 		} else {
@@ -584,8 +588,12 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	if (ts->status == HAL_WBM_TQM_REL_REASON_FRAME_ACKED &&
 	    !(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 		info->flags |= IEEE80211_TX_STAT_ACK;
-		info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-					  ts->ack_rssi;
+		info->status.ack_signal = ts->ack_rssi;
+
+		if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+			      ab->wmi_ab.svc_map))
+			info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 		info->status.flags |= IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 	}
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 68a21ea9b..38ec89a81 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -12,7 +12,7 @@
 struct ath11k_dp_htt_wbm_tx_status {
 	u32 msdu_id;
 	bool acked;
-	int ack_rssi;
+	s8 ack_rssi;
 	u16 peer_id;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/hal_tx.h b/drivers/net/wireless/ath/ath11k/hal_tx.h
index c5e88364a..46d17abd8 100644
--- a/drivers/net/wireless/ath/ath11k/hal_tx.h
+++ b/drivers/net/wireless/ath/ath11k/hal_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2022 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2022, 2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_HAL_TX_H
@@ -54,7 +54,7 @@ struct hal_tx_info {
 struct hal_tx_status {
 	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason status;
-	u8 ack_rssi;
+	s8 ack_rssi;
 	u32 flags; /* %HAL_TX_STATUS_FLAGS_ */
 	u32 ppdu_id;
 	u8 try_cnt;
-- 
2.34.1


