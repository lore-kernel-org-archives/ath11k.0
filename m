Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FCD606A696
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKlmHSkV;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hM0XF7lk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=; b=uKlmHSkVeOzqQo
	UeB6JfbLhRKzONm67gQ25PmYZRjSbC7sQ+yLmQ9IHnqa9FKlXmgHTVUCrfGFIJAwwNlB6I4doCcsv
	zI2SXSG5oWTtV+IReaJR+T3JvM9OTEGApJJZY84I1pYAoJZzR1YtOzBIv2Eg01gJ7QyRn5bsFkokH
	oK7ifj4LBH+7izK/FTuCYIAGSDmggVQUONkuY+7v9UoorXxscBpX/pXGDNx3La7c1EkiF7E7UBSJb
	8zuZFNtdropjbUkDoVJLFe0Uit1kEVwJfof+OfHXLp9WMnvdIIaNODWWUoAwX4dZ5a/vxSbxS4U/s
	KZdGDRc4OU46vk1ctcCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbe-0000000C0m9-147E;
	Wed, 23 Dec 2026 03:01:34 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbV-0000000C0Py-0cSC
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:31 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55e785b41fso224076366b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994883; x=1798599683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=hM0XF7lkGI1GXkJt+Sy2V1o4xtQwu+MqIG10nvxAbriINB2Y550wbFiH+feS/v5wJv
         +ng8W8tPSbIeZVBSaw1r55PCLJnHVgQCCqRuX0lmBkodzjkjYZeyeoJEMCav+btxsPJO
         VzjY4ecTpCKngOHFcnwL+uvWnLkGZPDn6Xaj3snjnvbzxkJU8BFfuldd8SEkMDsnSVdp
         /Q/5Uj7q+qDxKuczPGcry95VYX15xEBjNfMBx5x0ZcrtqOI0v25amNOuZfpLgiaPLtcU
         jgwTbR0Ci//yTwzXVVJeWA7FWDJ7NnBEID/rZMZzlTIVjPASARDu/l0NkMduUqlmoBid
         d+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994883; x=1798599683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=mgOb4anOz+j33ul9Q/EANQTSU8Dq+iydVttbgM6iXBgjzGp1Cv7Vk5pzNJ9y2zO6uU
         gXcal5/gN2IxtKF1vPlWN6vw114XD/p+m6k9a77yzq8hJiCzNeqJ8XYtDyCpZ6BhV2Jp
         e+hMml1mUDEsfoEidZnrop82gwgnO++ywd6xlmxsvxgDfe3fJVV3BRj9me+6113SF5fo
         nIZNWqEKiYAVKvjMCTU95za2DzdiltoaQpolyTXUK39n9xUWbvQmZpR5sl7i4L84Ue+j
         ePBQmObUb9E+d5sjuK+Hd2mxAIWRzhCELoc6odtzsH3MV6gHSF2tYd1iqVUBmMtmywTF
         KjEg==
X-Forwarded-Encrypted: i=1; AL+hErHde6OSRAdsU6AoLEIt+ebxPqjpKqO2yjVWQzpjC52ag/9TAYdGuASqlFZEsXUyoe6Td/oVW1k=@lists.infradead.org
X-Gm-Message-State: AB4q+uEAuRLpSrfrhPD6TVZzLuWV1VvZoMvheKoA2aRv/3YRGTkX1im4
	oDqOQT/KXMXgD4V4H5YONcV/1GomP0O3P6+biwa+QFpx3rmLgzsGW+2aNXTKf3uFfA==
X-Gm-Gg: AZFdTZdKV6cKHTuqL0/bOhs/snRvkaA/Rhsl22gVq+UcHPo/rFCyUHclWnjqyhhzedz
	WW23d2lWW3hZrG+TAwSap1cySigmyW5SZP1Lhk48UhFvMMPkUoUlbQc11ehy8n1cmRNgGFSlfaI
	/1AyojbdWnJfi6Gv1UqIBZ5NFM+d100+Ab9O84VsLROY+lGYSSTWNulHTmsIWCH6UV3U7/04aM2
	vP3s1VK2NnUl5Q5+kDargfmvE6OOncAfbkXEZV+qWCyHYtuwOwcfuItytENYTgAZ6KOarmmvyWi
	svAn6vX2GizAiEEa82GOzeDPpTt70XwlgGwR7paZYzDGm6/IEJy17ERoquBDoOGR4AlY039UWNs
	6fVLrfsKcK/fV8EOtGuuug6seNfTSU/fG3apPHbSX8nCKPNSWYiRp2NGdnneBFbfgoeB0/2z8Ai
	kWjuR5OTRz59lNaFTHRu3hRg+KT7PBymvZlOW6qiROn3KXgOCus7PeRxyR9zvio+u1Wpvd3PMAJ
	CsL0yEleIzazqPGz9OYfkOm142hjV/DoR31ecoXCtPrXvbHVShIRvhtezHRYvtRj3EfCLrmeWAf
	BT0Hzl2+s1YP91DYsHJ03nQjehUmVyQ8l/ijSxMabNIM2U0NzhVo+CUboH58+j9U6uQC/UJMaUz
	tzlE3iDGPYz+/CZOfEOl2c39hJhLDOGAwTaeKedfFl7SSRic1ux5r8C6hkDoKYvWmdlXfv3EfOX
	QK9QlJxn7LFfTjnpim0p25h4NzMzlGBK2HbJ+sIsbK59QnA4aQgkDRsGxgiCbKVwm03+RtDH/bm
	xEBDgBtlqU37zNwmbBa4XueKzm5nuU6P32+Z6RumCDSA69RQhkBxkZMY6vl1sDtvwYHZIkfwqj3
	U3+vXDn+axUHyIZfFicPmrlcOLMpOA5MqQg=
X-Received: by 2002:a17:907:da8:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c59ea92bb1emr273626866b.49.1797994883362;
        Tue, 22 Dec 2026 19:01:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: copy the peer address for the RX debug message
Date: Wed, 23 Dec 2026 04:00:48 +0100
Message-ID: <74cb7204f32799e7882277767653f71c57bc1a5a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190125_276148_FA829DA8 
X-CRM114-Status: GOOD (  11.65  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_deliver_msdu() prints peer->addr after it has dropped
base_lock. A peer unmap event frees the peer under that lock, and the debug
message then reads freed memory.

Copy the address while the lock is held, in builds that can print it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 0dd7fa0d11cf4..c0f83ca786492 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2571,6 +2571,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2589,15 +2591,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0


