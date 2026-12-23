Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E04D606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UQ/M91rS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UqMU+Pss;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c8IAi2WO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=; b=UQ/M91rSgX7LQ6
	2r4pGdW4CwrRh2+sHFZ9ub4eWCbggMNcmfuiuaFHjTc205N7/Srs+f/d2GkxBUdNOFVD+kVMCrtHV
	wqbagbTiP+1GLbh6zlrAJIz5mg+9dHpl+S6TeGSniC/lny4eZ/AKfK7JS7aH+gZVKvp87pP83mbgi
	QwCn8L34+7/oXIa5Nq1W0pcTg7pJEBRgGOOBJ7MdC+FloUE6SyY2u4ODG4jygG43r5q9hkP7EnkoV
	tKZwtUzGbYAiDJB3nXc0Y9d+uxDoBi88z7h3RomooMtyt+8Uhdh3smwNcS14TFuYgO5lnxvNW/yEb
	TlH2JXOMgzc8CFDC/g0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG04-0000000CcQy-0y6B;
	Wed, 23 Dec 2026 06:39:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG00-0000000CcPu-1qmX
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 06:38:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=; b=UqMU+PssXN+qSQYSUXAfIk+4JY
	SC6LFKIc49S06H5ntt8xd7hjG1b3eZeeDPJ9+0sQUgQ02dtl9w+e4a5l6C853XIMSho5RfSH8s1pH
	re3MBINPPCldXWkfDhFOQzjYnD78GFUeDsvSPbQLr0HDy3JPZt2kcj73hXhLEjbaF4kQpnqFYEN9H
	QRJN76a3I9qvwZKu+a6ReGdijT2ArFvlRNTsJL1He5O4npdi9lkOOrc2g3zw01kSYyUeFaDGLvDgB
	H7Ae0UFD/W95o4vnwm60/qAdmFCCZ6GQ3Btg+9T0CbGHkTmr6pN3f5+EiDEthapDM8xDHfgGjVQaI
	2bjxMw2A==;
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz3-0000000ByDu-2Or0
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:38:43 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1741897a12.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007875; x=1798612675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=;
        b=c8IAi2WO3jG7oGIId0D0dlONb6yngnHgLjklbWcKc3NjcvOrxX+noo7Q37usajoyG9
         NLz+RaAYiY66/Lixd7TGfGclmA0CEzkJxiyIlNLZdgJEZxK0BwXdw8EF2BCZZUbKWFoF
         XxyXAu3B0+rClBMAUFr4PIPv70y3CgY14+BaF1Ht1MCc2YlbrkrboOvmLDKf9bpNH+8I
         apEgOf2aRPoEtgy51xCntkkeTvj2SncodwdnitXkEnJIORI/ZPKYJIOt8qSNSbowsLRk
         /v1gSYIHKy5Rfebsf36yr2jX0sGw7pW4/vI29dYI69yNyxZ6P5YjBfHNGatceT5SJyBc
         QLAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007875; x=1798612675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CoKdJN7UhkiBi0ISq3ztruQrpq1ubYbr/DoUmTD9jFE=;
        b=LAVi/mGHqHk4anyLVc05HaeGL2rOFUlmJtM7/aOSokbecjduC4xOmRne/vI/nozQxc
         eIVJ+BocMHczq7x9geHT2n1iNpl+lcp5uKCqEUdrK+N2GxmJpi1yRrPvmhmuILJZbqrb
         82CI4IXfBj0RFvs4dsr6ovmnomgCVl37ij54Z7WjgKoB56HfaJvEGD1tQY6eUQ71l2Lh
         FqKohhbpakd1gc4wTW8NKbiu9wYvwxw7blu2goEu+zXsxpbjZh789HSLCHcJZE/9cxcz
         /IrLMxG3aFIRcFViMmbvNDNfCLULT6jP4DgwTFNWR8iL8QHSDkuGQJiJk3XAKUCeYxHW
         0jHg==
X-Forwarded-Encrypted: i=1; AL+hErHpYbjBrJRcN7k2a9c0HI6t8eY9yEU7Jff2hLevgHLtrVeDgyWbtuklXlBIvtKfmLS46Xoz0Fc=@lists.infradead.org
X-Gm-Message-State: AB4q+uG/0A23+t2rEmKrxYwiDvbsCLtQQKCnhMD3X3rajjusOkvnkPyW
	mH6+P4sS2DiLSLqHmUVj0R3WN8whG7JvNLca6pXYftz2dvZ54U9WMJfQdqss+KDR0w==
X-Gm-Gg: AZFdTZfvY6Yp3TfCwMH5FFjBiktNhhk5gu5EprwZQAhzn6St9P7H2/4heoIvcoaqXWL
	i44adnayuvM5Q+Dc7p0B47TKGeYjjgu7R2crJzJNdlnx5yE3YRP0ASBs6uzJBNhTy+6uWB8txuT
	64EneTVMZcwnTngsKRmOHnCK8ZCYFa9RL7n+PFDTzTNDUKWwHL9QqP4fcAq5wTEs6Nb6SvPua+T
	FvhOf5mv3h8FcFGQKxuJo/K7r6eXdICCUS4n0hgbUToal6mBgEnhD1XM2TgnLr2zBMx3fDLJcsM
	KUOGVUW1+7n03oMtoUSDHSqSOlmu/T7KmeSiHUEiTrwk95k62PmY2jzISeY7miEgVZtonw3pLcx
	OdvAibyqy+EWWtRI4Xu+HtbVqv5ou8b224UOd5TBFd/fP6T7bf8Zuhovghc3zxRdR4ZPEzpExPR
	kvyO/kb86vDuGdyBkbkyXaZ+Y/KpqhBNun5TS5jKmeM8azcaXVOvQCLAYZ6NwsBXKbG7nL0cy/3
	RPCJegwvVZYUEppFEv+xwsR+m0MGR+XGU5gTuxvX0uOxwsabMfF9ZcH1WB5awY2QZkSxYKSfvRo
	ylb9QhsZ0vSe7UC8rBD059suap458sHajPjd3kw5PPSKNlW8aylca0yeLfo1+RiwWo+qGd1dElZ
	0ASknB5AHzQ5Ou6iZhLHJO4oZMsa4mBeb+ZlVCXpHr/GcvnqBHEFuZODFG7+ZEBWGhjz3r2+9T/
	mXzAV40xBDdMMnE8DjTi7D7ZJlMnGECtneZneAgErWxbncM8BP85cRPhmpNDElxUvARuf7Y7DqZ
	iDUMIBQqy3SywrwwLwMlxHCNJIwKm4Dx0/kdDXsPRWjRUsyMfD/N/15GZljuOGoKPaVQF3zpUwD
	KXUpkS3Be7NfHRyXwfDtmopgp+y1Kis6tQ==
X-Received: by 2002:a05:6402:1e90:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6d2fcc603f8mr2882061a12.1.1798007874590;
        Tue, 22 Dec 2026 22:37:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 5/5] wifi: ath12k: give mac80211 802.11 frames of a station without decap offload
Date: Wed, 23 Dec 2026 07:37:39 +0100
Message-ID: <6f6fe86c5c174e294d58f923125633d7b82bb8ce.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_063802_320778_04F3855D 
X-CRM114-Status: GOOD (  18.61  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With frame_mode=2 ath12k hands the received data frames to mac80211 as
802.3 frames. mac80211 takes those only from a station that can use its
fast RX path, which excludes TKIP, and drops the others. No data frame of
a TKIP station arrives, and a frame with a wrong MIC is not reported
either.

mac80211 tells the driver with sta_set_decap_offload() which stations may
use the offload. Implement it, and give the frames of the others, and
those with a wrong MIC, their 802.11 header back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h     |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c    | 25 +++++++++++++++++++++-
 drivers/net/wireless/ath/ath12k/mac.c      | 12 +++++++++++
 drivers/net/wireless/ath/ath12k/mac.h      |  3 +++
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  1 +
 5 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..84a14537c8a0a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -545,6 +545,7 @@ struct ath12k_sta {
 	enum ieee80211_sta_state state;
 
 	bool enable_4addr;
+	bool decap_offload;
 
 	bool is_authorized;
 };
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..636d7806c466a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1143,6 +1143,22 @@ static void ath12k_dp_rx_h_undecap_eth(struct ath12k_pdev_dp *dp_pdev,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
+/* Only the descriptor of the first MSDU of an MPDU holds the 802.11 header */
+static bool ath12k_dp_rx_h_needs_80211(struct sk_buff *msdu,
+				       struct hal_rx_desc_data *rx_info,
+				       struct ath12k_dp_peer *peer)
+{
+	struct ieee80211_sta *sta = ath12k_dp_peer_get_sta(peer);
+
+	if (!ATH12K_SKB_RXCB(msdu)->is_first_msdu)
+		return false;
+
+	if (rx_info->rx_status->flag & RX_FLAG_MMIC_ERROR)
+		return true;
+
+	return sta && !READ_ONCE(ath12k_sta_to_ahsta(sta)->decap_offload);
+}
+
 void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
 			    enum hal_encrypt_type enctype,
 			    bool decrypted,
@@ -1178,6 +1194,12 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 			break;
 		}
 
+		if (ath12k_dp_rx_h_needs_80211(msdu, rx_info, peer)) {
+			ath12k_dp_rx_h_undecap_eth(dp_pdev, msdu, enctype, rx_info,
+						   decap_type);
+			break;
+		}
+
 		/* PN for mcast packets will be validated in mac80211;
 		 * remove eth header and add 802.11 header.
 		 */
@@ -1194,7 +1216,8 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 		 * Note that ethernet decap format indicates that the decapped
 		 * packet is either Ethernet 2 (DIX)  or 802.3 (uses SNAP/LLC).
 		 */
-		if (ATH12K_SKB_RXCB(msdu)->is_mcbc && decrypted) {
+		if ((ATH12K_SKB_RXCB(msdu)->is_mcbc && decrypted) ||
+		    ath12k_dp_rx_h_needs_80211(msdu, rx_info, peer)) {
 			ath12k_dp_rx_h_undecap_eth(dp_pdev, msdu, enctype, rx_info,
 						   decap_type);
 			break;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d6e0bf90b344a 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7951,6 +7951,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	unsigned long valid_links;
 	u16 selected_links = 0;
 	u8 link_id = 0, i;
+	bool decap_offload;
 	struct ath12k *ar;
 	/*
 	 * Since ath12k driver does not support cross generation Wi-Fi devices
@@ -7977,7 +7978,10 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* Not repeated when mac80211 adds the station after a recovery */
+		decap_offload = ahsta->decap_offload;
 		memset(ahsta, 0, sizeof(*ahsta));
+		ahsta->decap_offload = decap_offload;
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8231,6 +8235,14 @@ void ath12k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_sta_set_4addr);
 
+void ath12k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+					 struct ieee80211_vif *vif,
+					 struct ieee80211_sta *sta, bool enabled)
+{
+	WRITE_ONCE(ath12k_sta_to_ahsta(sta)->decap_offload, enabled);
+}
+EXPORT_SYMBOL(ath12k_mac_op_sta_set_decap_offload);
+
 void ath12k_mac_op_link_sta_rc_update(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif,
 				      struct ieee80211_link_sta *link_sta,
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a39..fa76dde0c6c55 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -257,6 +257,9 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 void ath12k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 				 struct ieee80211_vif *vif,
 				 struct ieee80211_sta *sta, bool enabled);
+void ath12k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+					 struct ieee80211_vif *vif,
+					 struct ieee80211_sta *sta, bool enabled);
 void ath12k_mac_op_link_sta_rc_update(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif,
 				      struct ieee80211_link_sta *link_sta,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 05cdb8e88827f..9601674c78078 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1370,6 +1370,7 @@ static const struct ieee80211_ops ath12k_ops_wifi7 = {
 	.sta_set_txpwr			= ath12k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath12k_mac_op_link_sta_rc_update,
 	.sta_set_4addr                  = ath12k_mac_op_sta_set_4addr,
+	.sta_set_decap_offload		= ath12k_mac_op_sta_set_decap_offload,
 	.conf_tx                        = ath12k_mac_op_conf_tx,
 	.set_antenna			= ath12k_mac_op_set_antenna,
 	.get_antenna			= ath12k_mac_op_get_antenna,
-- 
2.53.0


