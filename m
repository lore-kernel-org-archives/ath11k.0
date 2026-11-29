Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F205606A699
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e0XtVver;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Uei5sRRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=; b=e0XtVverYsiBFg
	By6DPh7Eu+O1WeZxZ0Cf9RzN3Z3gbZHrdD3K9/zUr95jmuv++DabpNnltQqKc8UDX2eUflsvkwP6o
	zDTa/Y29POkDmKk13I5BMMeD5EA63F6HX8BFI8MN8FBrmFAw7AKHyvu5fov2VKqf4HVSxaoWHOCU5
	8YBBmOtrgRsBkwfMmh7UHZ/79BdFC4iEcxFS4GWjbzHdHbIM/83gQTNRf7P6yl3Abez8zyapCQjoa
	lfzQfA+VOY1HCnW4jKVZQ5nWisjrKwkmjOEx5FzK7EBejGymkwthZOYOMUSA/cfMPdVs0F50d3rAf
	3s6jGkUtPfRXf8vAWiBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoc-00000001NJz-0iln;
	Sun, 29 Nov 2026 00:30:50 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoZ-00000001NFK-3huX
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:30:49 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so10537209a12.0
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912246; x=1796517046; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=Uei5sRRrnBOjurfhm0IIZY8e05hz+fkJcqTRwgbgaebUvRdejilaH0h98sUYd+xsjZ
         OfrhJzQmcVIxdQeyIhRYSNVh1ex6NmsAEX5M6V5RoALEQJ8uTkGK2F9ktv4E4eLYLnio
         FPcqnVKQpIx70XK6w76uwim71UpVXzZ2Gd+fVWk+vnZWtGTqEC7cix0S10xasXN5d/9u
         Az7elJQyH1rs5nURwvoZ0HhiWgpbz4VtHkASC5rF5GsJw64JkrnP3qyV/BPSm2tLO/9l
         FMoBQLImgyubV534CutI28gUpRo25CHdgMpTqYbo017WyrPl3PaTtMCxVIxc8DmgfzSo
         5v7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912246; x=1796517046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQkbM1KeVKhni4/PdT9tFsqFf4P5uyelvkKwTq3pz9g=;
        b=EMAdWajgjyDgwveOmyWriRuv2pf23nyagw64Jr8PtRoaEZv1UpmsfwAbKwx5aQRdZL
         VKQ7QO+3qkmCB5sUEqPyuelcBP0r2lSSl88+W3seKOczE9sObThFQw8Z8Po3DN0Kzx4K
         wBwiOgYBzFjP5l60zkvtVwfIQuuBmwmThmVmvjoOSVM5+TnEEDiySj5f/nekRloiLKcH
         Fp4JF4p/oziV9Yt9Mpb1df3+J1WTnM9ddQGMV1rSiJNLXSpNnk/fltpiilBADq1nMCCE
         koIRyn/HdOxuJ1nsoyKO9ZBuxJUcS3I0f6IUUIFvu0YxYtC/Ms1ZJI+K2yqt5tnRvupb
         SorA==
X-Forwarded-Encrypted: i=1; AL+hErEJeaaeOliGaljh1h7rVk7Xl2/H8neGslKJfJtL65oOF47Aqq8RuKKsNbceUlKOShKINBC80Ws=@lists.infradead.org
X-Gm-Message-State: APuU4Z+X5J8+VvW7EAvSHiuN0c6jQSISRu9KTLAXLU41AkPJcgmZ25e4
	Z6gpeuerLcoV57Kljntl8rnLvlJn0T7F3ns6+GQgU6Zxq0yHsd93QC+r6mQPqRnF6Q==
X-Gm-Gg: AZFdTZd5FIbRADgnNR/IPscIGD2wpphs7hUOW+ZBnAPMrdH6+gx4xTA2jwBCchcyaPr
	mEo3ViVhFEDjNBB30uljVs1hB9rR06ydLKFLmZ1TUvZSnVsJYLBADYZB/cuNI6jtNLWdqUoB8U+
	uifKsQJCeDQ8s/rYTaIdZJI/7PHuo2K7b6WjrtfReAdPLDMZoN4cUjWomPcZt5UCiNbMjR/Nt28
	NmBRGwcF3sGkczPRvMWOOiq+iKJASKd76A/yJBPrLIwNulMeMNh4W2nM2IzEDwSeDtrnAkmkU2M
	uPF+AkwrSxi+4Qjss++LyZEIIee3gaaIy4zWcw3HslNk8xAdMdBjuoAflN770rej8J/dnjTD5Z6
	tJhE0XX7ufbDTmWJfwT+5vCs/d5K7DcrtThEFbzZMUx9Rn/6waAvtz2ic0q4YSKVbdNPGg/6ThX
	VPatV4zuVI+SuzAiKCfvYeSkTcZ+zRh+5TFbdzg07y1m3BE6PPNNTXifgoPPmzuCm1TLLNTs/qH
	POEIf48UvBEWSQyOnzkgbxuDTcuAfYp6Tq8qhfpq64JafbrLwWAtOSRzTxQq3SWvt8sdfpmq6y5
	pZ9hBFXkAonclVv1HYggiywOl7iyvE0Chi58DNoNC9cct43SxJTm0BA3OWXOYA0SjSIAqMtqpJO
	YRT+55BhlkskZJo1DAIigq+F2wAL3OgI4mIRiz8BcWZjs9rrrxbo2Zm+CAoT91HY8vyRkIX8WKi
	6DIHeuv1ygShDdwpfr58Ln41Xu9o1DGNzzbGS+EAWFsJnh10E9KCgRyeOvt8LN68qPkfMwLC1ov
	tTLN8YVgv/OtfM+HaLfpTGP2/GIoJPAK77hmiJrkqVp7ieTS+g50DKY3aiYj5Sq1MKx0Yqw6pA9
	acDgETUIFLqB2wa8uY9NDWIbpVFbV58iNQ==
X-Received: by 2002:a05:6402:13c8:b0:6b5:8695:f839 with SMTP id 4fb4d7f45d1cf-6ba37ed815dmr21344896a12.45.1795912246231;
        Sat, 28 Nov 2026 16:30:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 6/9] wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
Date: Sun, 29 Nov 2026 01:30:32 +0100
Message-ID: <20261129003035.214349-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163047_955256_4963D97A 
X-CRM114-Status: GOOD (  11.12  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tell mac80211 that the frames its netdevs send with Ethernet encap may
be TCP batches with fragments (NETIF_F_SG, TSO and TSO6, up to 16
segments), on a device whose TCL takes them (IPQ8074). mac80211 segments
them in software on every other path. As ath11k enables airtime queue
limits, mac80211 also segments a batch whose airtime estimate is more
than it can charge to one frame, or whose station has no known rate
yet. A batch that is dropped returns its airtime charge to its station
through ath11k_dp_tx_drop(), as the other dropped encap frames do.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: commit message: mac80211 v2 sets the encap features on every netdev
and takes them away from frames sent without encap, so the message no
longer names netdev types; it segments a batch for AQL because airtime
queue limits v7 enables AQL in ath11k, and a dropped batch returns its
charge through ath11k_dp_tx_drop().

 drivers/net/wireless/ath/ath11k/dp_tx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 2c73c794ae1b9..9f11c41ab3898 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -15,6 +15,12 @@
 #include "peer.h"
 #include "mac.h"
 
+/* Whether the netdevs of this device offer TSO and scatter-gather */
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab)
+{
+	return ab->hw_params.tx_tso;
+}
+
 static enum hal_tcl_encap_type
 ath11k_dp_tx_get_encap_type(struct ath11k_vif *arvif, struct sk_buff *skb)
 {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 53b5df344ef3e..def2fc77031ac 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring, int n);
+bool ath11k_dp_tx_tso_wanted(struct ath11k_base *ab);
 int ath11k_dp_tx_gso(struct ath11k *ar, struct ath11k_vif *arvif,
 		     struct ieee80211_sta *sta, struct sk_buff *skb,
 		     int held_ring);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a2fd2d1fea6f1..b6077f0e39a62 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10731,6 +10731,18 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_ETHERNET) {
 		ieee80211_hw_set(ar->hw, SUPPORTS_TX_ENCAP_OFFLOAD);
 		ieee80211_hw_set(ar->hw, SUPPORTS_RX_DECAP_OFFLOAD);
+
+		/*
+		 * The TCL takes a TCP batch whole, with its payload in
+		 * fragments, when the frame goes out with Ethernet encap.
+		 */
+		if (ath11k_dp_tx_tso_wanted(ab)) {
+			ar->hw->encap_netdev_features = NETIF_F_SG |
+							NETIF_F_TSO |
+							NETIF_F_TSO6;
+			ar->hw->encap_gso_max_segs =
+				ATH11K_DP_TX_TSO_MAX_SEGS;
+		}
 	}
 
 	if (cap->nss_ratio_enabled)
-- 
2.53.0


