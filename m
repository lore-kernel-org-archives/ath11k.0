Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B192F606A320
	for <ath11k@archiver.kernel.org>; Tue,  1 Dec 2026 02:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zi1+zA4D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kObXoDLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=; b=Zi1+zA4DQEe1EM
	m8RX2lXDGa5eoaWd/b4S3/c9d8jMEng/TcRuLCKK036pib/7QqBx5Y8/1Tsi9DTeOv1HC3V10q1Jp
	rlwrlrnXrGsTVl4XxVeAWtYiOrcp0WdoFVNj7QctaMd84ouMhe6khAqmoJ71TNsuogKGAd9nufMMZ
	xzIc9gBHJVTi/wvpESK8UpnYXcxIsBQBaiaySs9P7pJyhF8ySWhbxkGLhiM+ICZxhb/ivCx3FR5LQ
	4yo9eMynHc1z4+L2Fk1yDyayvaL/8fRUT725GvuyXVa+GXjfS31pgRPyBPDVDxv0Mj6P54UzY2vg/
	j3W/09B9Np/dhgiHHw3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDaf-00000006K2E-1W5X;
	Tue, 01 Dec 2026 02:27:33 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDab-00000006JyX-0JHc
	for ath11k@lists.infradead.org;
	Tue, 01 Dec 2026 02:27:32 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3863db981d4so15566621eec.0
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 18:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092048; x=1796696848; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=kObXoDLGEaAHgNLAg85AalP12o1zCKMrc8oPuYJlasuXDTWuhNU7sZ6ady8HZh2chp
         /WTIMzqlzKQ4j0i+TflgBfo3KX9okMM2gDwVNBFaMpiXWYSKdkkULsFT3l6weQVq0RRP
         lrTsV9mRkgmD4JPFkLpqdOfX9e3r/8j6jKmZvjiEBGTp7lZNFZiRoCfMOxDsLuFCvF/E
         90MqsEUcNm22y3lAUe7uXEUwTVa10Vwed/GMuAf8vdIKtfcHSM9Otv66TDXveA8xPJ3y
         du5nZZ35ZqkbDDzgKf0R/pLShXS3rmgjUdynrq5t3A9ycsKeK78X/lEz3PLx6xTf1ZD1
         xZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092048; x=1796696848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=RXCDv5AMw4aBg6mXS8vrgeDs9XnbM+OQD/XzxGCaaEN0HuS3AKUX0nDlda4hCjcIAM
         Y4mdN5txIVIzyPT6zP+b2X/u9Hm1+4JmxAx4taOoOleJz2BcWu5dn0wZu+f9fZ7wdTGW
         edAq0Fq69C8WXwclLhtFBlESDwybmK40bCldiBu5gjifB/pTTS7+ztPfgEQyAEdL9fKl
         TM2ze20xsE2lHaHaphzPy9FeQLB75bis65qm2XFEhiNENF612MerWOehGzcWVkU3VQNl
         xFddGqykQ0rhFSXj5oemLP4Aoov4pVoImpbTEVGZqVbsnCaCaDQlb0sGfhJW8KU3bJJv
         hhUA==
X-Forwarded-Encrypted: i=1; AL+hErHxAW7it8oBC1JMFEq7wFRpVWjXluablvxm/naJD+cZ8JeUbg9XMXyRDPpx3TedlF4KQyRZHCw=@lists.infradead.org
X-Gm-Message-State: APuU4Z8+GTuXqubdA3nFQdfRS1LIvO/yVs2Dp/vvQebHKqZTtK0FJUEj
	22v1QTx+qXWeMl6n4jY2kDS09LAwNebJhNYzfjYjzxQZiYKCTkdLqTw8
X-Gm-Gg: AZFdTZcoTlf5viudQCqFJ/0V2zjsoiQjkPmYB1PE8IJCxCiwIky0wHTeqSu+CLiS/B5
	d8n96IZ6yEbs+iZ+7XVEhmJOmDzY4MBGikVfc9KIpaDWmjIxPBwv50IucuMDzhYCEzmRXMjdULT
	PvwLsXPmhUDCsVVRwFDH4hp0aOlV1ibIx7fMQFtDB3KaMIc4gzL+cRfZG8oJSAX+dX4zju9o3lZ
	EqRsLnyrAvlfd1VY3bv2a4HYRWQ6ZahFxoOICny/5PRrcYmCXPouN4b7C+Xof1jwf4wcIuO/EIm
	fjU8VNkTmLxB+fgZ99HVxZXPLfgS63WnE57HZwT+7TbUUXuZ0VUTaqgr7ohoFWNzFAap6ZMcQhr
	Zxsta/JD2kZV/oWCJsriYzY4QCZXCIj+lEnUDcaLKHm9oA2yn7g6JjcDE8laQVg7IlrhTRhNDDN
	34C48nrY3AM0FtQe8E+u35fP+0e5sSV6Kiy8U/0Wifo896ofW+MkEl8NG0dzUeNsHSGdoe2rvzy
	ZSlaiUKAMQMyKSUMqaboBqN31AZ0xGX3UOSCsXT6n6nG11jwMv/u4c5Woy/ObIcIuQFJjs3lAq5
	oG4Y34selWzU/UldkosiADYtGo1fx3GWoap18X4dN66R5iI=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr23449686eec.21.1796092048091;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:27 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 1/2] wifi: ath11k: fix ack signal strength calculation
Date: Mon, 30 Nov 2026 18:27:20 -0800
Message-Id: <083ae2cbf5ba4cf6c3f2a03a2c84c2c5c87a470f.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182729_125709_F789C274 
X-CRM114-Status: GOOD (  14.03  )
X-Spam-Score: -1.8 (-)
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
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  4 ++--
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 22a0d5070..52f0c43ed 100644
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
index 61be2265e..795fe3b8f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2021, 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2021, 2023-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_DP_TX_H
@@ -13,7 +13,7 @@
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


