Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2DB606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FKY1QIyf;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FNaGjfje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=; b=FKY1QIyfg/RIE2
	BlMQleWV/2titAO54PIakqoVlaS3miOY/mHq7DMsuaxfRfnLztKrJoSRvnQYJ1JYfcV++ZVzTS382
	/reyzBiw0ZDXzUBfQPqq6tQBfE/yYkKMpZSmhTrYaO2dVuVCsP51mqnT3268dtDPDhJ/Npjtpuj1N
	Xr8PXResApPoBRx6tyUGDaOVLMK4anYErPOIouzFGafEbS7T5Ffro2OwtdYi676XNhgpGWyw10Xmo
	IqUZEuJ7rq8yVbHwJfgrRWiM1u1HuQ+GYEKBx3esC5Q/Ai1zfVQPMuGO9Qam7iZu/rULPbVCePF72
	05dd6FAxQY8EQlhbTksQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFzg-0000000CcEA-44lt;
	Wed, 23 Dec 2026 06:38:36 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFzc-0000000CcAl-0GPC
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:38:36 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1754441a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007910; x=1798612710; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=;
        b=FNaGjfjepgO/Q8EpAVaiDlgAo7qiXs+LKbFunfIwpsZmMhtovR8ECTn5NWT+QjH1sZ
         DQPF6ZhIOSaGn0FxBjX/lComwMRhz3Jl9lEkuIVcHHF14LLYwdSOyEPzcX+SB+PPJERK
         sEXO78RHYak9gUj+BNgk651lp9JETk76bqwV3ePYPU5DterRCHc3Ah+P3T0mio2plpAJ
         9s+pFW180N1WGqgls2ySLLnOugPVd5P6SIyvaVx8pow48LZ2sovDnyKH2erd56xAcUQj
         bBpk4LJaeUUXTx0iYZUJuYm1bzpuhOktbUZfGkat1WIs4HJydNlJlvH/cZAcv7D1L0bF
         a38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007910; x=1798612710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUgc11VOv4X8Tkfn6abg8IaiGbi7HAio/1lsGZMZJSg=;
        b=daHaBzGW0VCM2PlPIM2govB/khgv6RAk56DOiKDCDyPsGxZDxRBONS9OkCQkGb5e6d
         NaTbqJXE+IXoHWWpBeBKjtUpG07BgkN24miB8AUrDlH2vlI+y0fueU1ogqefzrwA989z
         +/YjzhDOXFU8K2zieSsiPP3avLh8mSalDMcOWKKItt6/E6Mde96gh6eRdpVdsIiCu4Lr
         iQXaPdZGb2vC6BukinbPPLGH9trZ6i2D3oW/CT/EW2tUtIgK5ep6wOjUJ5L5u2Dmuhcv
         0zISFuKqJCHWWxPMC+LG3bgJdpQpJSHWBRXQEmb8xI1Bz/nP9K+GuDYWSkpRVmp4lz29
         4hMA==
X-Gm-Message-State: AB4q+uFW1rCX/OMBh78vCMeyGti4fbyoXz+1HL/x2z/PXW1Chxn1lvRA
	hAX9EumkHnvxuMdGLFHS9U43RJTF1i8tPTZsmQpOwTlJPC0xSzLnjtntyrXOPXWPYg==
X-Gm-Gg: AZFdTZcfQmNrOCa+z3e5NATpxaUD1NSJ/04KSy3SsC5nMAv5jQ2mw8VXQEVnFyBvQMZ
	bzGgV84rT0Yvsm7gPo+ihxxMQRGgV5SNY8pTl/lQC+XqJLXb/azIvRSJR2fyL03DkJEvnP0pDOK
	xWbtNeo/rvbdLvgYrB+X/IYPFlq8zsFivaHzsTSfiuHhZ76YYcl/y5S3dxjjCeTitg9dBaO82gA
	a/lBn9HJkQRkNDwLMn+iLhdTanZfLQ3PlyHgzbyDsKTtDgwGLpDBEhbLREhOMBi4Q6iGH+TyjdG
	dP5N6J3ZkU0fWWecsIWzDtGueLrd42NOHZvp5eAqOtTl2uKUuFPieR4jgndl7ZEkLcqmWOJax4F
	4nKTKQo+yIGQVi51aEP4G0UkbrR+7eHM9XtLUza9Ulep7P+ap418+emILCY3oF7l56KsxkkFD+V
	pG3efqYY29ukdXJG7OA0oH8DIvk5y71w7GlX7X7ecsiJ+a+oIftw7ftcypRFFfrWUXB57xzGFjW
	cgSdKQp049Ti+Wf5kVOWVMUwEBgfbD6hv5wpd61DkoVxa9IIZnHqOINrKbuHKCHHuBz7nDKjQCd
	gZYrG7TukGs0QOhdRLAfR1ng0aFAxzdrHvEbepToVuGTZ+EqiScYkSA4BuextWKntTAXV1ByAUq
	QjPlVvfpu56G1DFvq+dmTYchP+jisv0phadIR/zPqD51LhVu3GHdIGU+EScQnwPlsgab45LT0d8
	e3SZF9MDcq/AGs8t86Mxz1KtgC68yHepsFc63nn4CLlTFUvex4QM7zQK9UyXxLeT01fsOZqYBCo
	zxzLwEZjCqgv1XY4BlEShZLlvK0e1ELHTjPTyueLm71GTgVnVbgfECYbwEVcBMVAjjjS5BMwSzf
	goR78vatmAkE4vhdFSCOTpqt2FEecF12yA==
X-Received: by 2002:a05:6402:ce53:20b0:6d1:60fe:af68 with SMTP id 4fb4d7f45d1cf-6d2fed37c7cmr1950851a12.10.1798007910094;
        Tue, 22 Dec 2026 22:38:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 5/6] wifi: ath11k: offload the encapsulation of 4-address frames
Date: Wed, 23 Dec 2026 07:38:15 +0100
Message-ID: <6501105d5577c42441d12156df9c8d6fe41d3f1a.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223832_219660_37C087F5 
X-CRM114-Status: GOOD (  19.10  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With frame_mode=2 mac80211 passes Ethernet frames to ath11k, but not on a
4-address interface: that takes IEEE80211_OFFLOAD_ENCAP_4ADDR, which
ath11k does not set. Every frame of a WDS link gets its 802.11 header in
software, and the firmware marks the ARP frames among them as A-MSDUs, as
the change to give an Ethernet mode vdev Ethernet frames describes. The
hosts behind a WDS station get no ARP reply and have no connection.

The hardware looks up the peer of an Ethernet frame by the destination
address, which in 4-address mode can be a host behind the station. Look it
up by the AST index of the station instead, as is done for the access point
on a station vdev. The hardware sends with four addresses to a peer that
has WMI_PEER_USE_4ADDR set, which ath11k already does.

Set the flag on chips that use the peer map v2 event, as the index search
is limited to them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  2 ++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 26 +++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   | 16 ++++++++++++---
 drivers/net/wireless/ath/ath11k/peer.c  |  3 +++
 4 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index ca8ae4792a570..a3d458704b0a1 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -570,6 +570,8 @@ struct ath11k_sta {
 
 	bool use_4addr_set;
 	u16 tcl_metadata;
+	u16 ast_hash;
+	u16 ast_idx;
 
 	/* Protected with ar->data_lock */
 	enum ath11k_wmi_peer_ps_state peer_ps_state;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 10a27aa70cb46..5ed7b9346a9ee 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -139,6 +139,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	u8 ring_map = 0;
 	bool tcl_ring_retry;
 	bool sw_encrypted;
+	bool eth_4addr;
 
 	if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)))
 		return -ESHUTDOWN;
@@ -148,6 +149,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		return -EOPNOTSUPP;
 
 	sw_encrypted = ath11k_dp_tx_is_sw_encrypted(ab, skb);
+	eth_4addr = info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP &&
+		    arsta && arsta->use_4addr_set;
 
 	pool_id = skb_get_queue_mapping(skb) & (ATH11K_HW_MAX_QUEUES - 1);
 
@@ -186,9 +189,12 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
-	if (ieee80211_has_a4(hdr->frame_control) &&
-	    is_multicast_ether_addr(hdr->addr3) && arsta &&
-	    arsta->use_4addr_set) {
+	if (eth_4addr) {
+		ti.meta_data_flags = arsta->tcl_metadata;
+	} else if (!(info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) &&
+		   ieee80211_has_a4(hdr->frame_control) &&
+		   is_multicast_ether_addr(hdr->addr3) && arsta &&
+		   arsta->use_4addr_set) {
 		ti.meta_data_flags = arsta->tcl_metadata;
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_TO_FW, 1);
 	} else {
@@ -208,14 +214,22 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	}
 
 	ti.addr_search_flags = arvif->hal_addr_search_flags;
-	ti.search_type = arvif->search_type;
 	ti.type = HAL_TCL_DESC_TYPE_BUFFER;
 	ti.pkt_offset = 0;
 	ti.lmac_id = ar->lmac_id;
-	ti.bss_ast_hash = arvif->ast_hash;
-	ti.bss_ast_idx = arvif->ast_idx;
 	ti.dscp_tid_tbl_idx = 0;
 
+	if (eth_4addr) {
+		/* The destination address is not the one of the station */
+		ti.search_type = HAL_TX_ADDR_SEARCH_INDEX;
+		ti.bss_ast_hash = arsta->ast_hash;
+		ti.bss_ast_idx = arsta->ast_idx;
+	} else {
+		ti.search_type = arvif->search_type;
+		ti.bss_ast_hash = arvif->ast_hash;
+		ti.bss_ast_idx = arvif->ast_idx;
+	}
+
 	if (likely(skb->ip_summed == CHECKSUM_PARTIAL &&
 		   ti.encap_type != HAL_TCL_ENCAP_TYPE_RAW)) {
 		ti.flags0 |= FIELD_PREP(HAL_TCL_DATA_CMD_INFO1_IP4_CKSUM_EN, 1) |
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index db926d1670ff0..7627df5ae5e08 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6517,12 +6517,14 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 /* On a vdev with Ethernet encapsulation the firmware marks an 802.11 frame it
  * queues itself, such as ARP, as an A-MSDU, and the receiver drops the frame.
  */
-static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
+static void ath11k_mac_tx_to_ethernet(struct ieee80211_sta *sta,
+				      struct sk_buff *skb)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	unsigned int hdrlen;
 	struct ethhdr eth;
+	bool use_4addr;
 
 	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP ||
 	    !(info->control.vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) ||
@@ -6535,7 +6537,11 @@ static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
 	     info->control.flags & IEEE80211_TX_CTRL_PORT_CTRL_PROTO))
 		return;
 
-	if (ieee80211_has_a4(hdr->frame_control))
+	/* The hardware builds the header the station is set up for */
+	use_4addr = sta && ath11k_sta_to_arsta(sta)->use_4addr_set;
+	if (ieee80211_has_a4(hdr->frame_control) != use_4addr ||
+	    (use_4addr && !(info->control.vif->offload_flags &
+			    IEEE80211_OFFLOAD_ENCAP_4ADDR)))
 		return;
 
 	hdrlen = ieee80211_hdrlen(hdr->frame_control);
@@ -6602,7 +6608,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		ieee80211_free_txskb(hw, skb);
 		return;
 	}
-	ath11k_mac_tx_to_ethernet(skb);
+	ath11k_mac_tx_to_ethernet(control->sta, skb);
 
 	memset(skb_cb, 0, sizeof(*skb_cb));
 	skb_cb->vif = vif;
@@ -6981,6 +6987,10 @@ static void ath11k_mac_op_update_vif_offload(struct ieee80211_hw *hw,
 		vif->offload_flags &= ~IEEE80211_OFFLOAD_ENCAP_ENABLED;
 	}
 
+	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED &&
+	    ab->hw_params.htt_peer_map_v2)
+		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+
 	param_id = WMI_VDEV_PARAM_RX_DECAP_TYPE;
 	if (vif->offload_flags & IEEE80211_OFFLOAD_DECAP_ENABLED)
 		param_value = ATH11K_HW_TXRX_ETHERNET;
diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..36370991a1e4a 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -453,6 +453,9 @@ int ath11k_peer_create(struct ath11k *ar, struct ath11k_vif *arvif,
 
 		/* set HTT extension valid bit to 0 by default */
 		arsta->tcl_metadata &= ~HTT_TCL_META_DATA_VALID_HTT;
+
+		arsta->ast_hash = peer->ast_hash;
+		arsta->ast_idx = peer->hw_peer_id;
 	}
 
 	ar->num_peers++;
-- 
2.53.0


