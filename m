Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE5B60A2617
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmgeuCfG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=caJDOKKV;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pyaRoahC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=; b=EmgeuCfGhX9c3g
	+EYYaJuwBb0PR8K+w42qN1dv0RuUlmsJZzJMttENSm5kbee8NRrce9ytUzG+ZQMXr/vr2EgL/MfCb
	qu8kTnkn81XImDwAZR94tGyue+94XQecOpZwySqrFGXnnO6ZjubJkN6CwA1VbzleY6Z0703hRUotn
	cXk0QL4Fumuu9Z7tXPgO9ywUg02qpAIqICbbQ0Yk86Xot1lUeNrcXwZpxnS+CiDKVKczNu2I0dsF6
	abr4JtSC/1/ToEKI7Id2mtrLPMxcMmWgVINxjRr9FJ/H6jetGKaeF1x7/yL4IB3ZtRJ1bRDlRZN5d
	v+CNLcNG80T89pMRYJbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMv-0000000DU3Q-3Nji;
	Wed, 23 Dec 2026 13:27:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMq-0000000DTpI-33Wv
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=; b=caJDOKKVi+3CLtvpVP4a+v3BQB
	XywUPIBMWd5Rs6GwQOwL9WonJQq+IeHR+auE4zymZirNyjfjN3pDRJOtaYLS9K6cRVy+3+MRQuWDD
	Q5vtzCSkVdYoRlybTEgJW2Q4RipS5WYZ6h0/e5QCRYu7S4dOdLwrTVkrNYAiU0JNbuFSrqmjDC5t3
	apLfCjvLxwYaG/cZP2VWhm2D+Q3YT7nXqCxJ3Noejlfkveij9gReiHIxuvvCX6G36weH3UnjRjhII
	pwEvn4jq9BMeBNMPXfMfkN9uQV3jm2HveteGxHuhokzPo0E6edmfhpxPkIx3TuKUBLXE0Y/Gdcf/7
	sc1nSp8g==;
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMn-00000008LXE-27uA
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:55 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c598f0c533fso270391666b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032412; x=1798637212; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=;
        b=pyaRoahCkz7ZjzD0T2P/FvxmVDBdI69iXsDVq8mJKoP41M60V0wxLOt1sSbPWp3csE
         xKxjpEro/aAHF3YC4POEHdyrAwfn/LHsaQfWctYtB/kHNYk04xJBXZRrl8usFxM6dOWr
         vi/qtbszsDt/S70nEYydINQHBzoso3rAuPYAVmnxTp9OAoZpvv5hIncyjomxNG9xYugF
         lWkCyqhUBTlVNIvBFLCGZ1rJ1dWKH8+HZ5S3jDdsrz+y6cJw8eMRZTALZ9DWTctqg6tS
         CSh1ovoAgqUeSrHdly0D7Vzt0L/kVzWgiAmo5EsaXrVDvkbrCQn6JWSGaBawCiJ7i7Kg
         EVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032412; x=1798637212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=da00MkiCZbRNA0uTypoPgI/r0xa6+3wQ0hx4m1IPJE4=;
        b=NFPc8HVkF6f6OFD3ONehsxbMgvydvIy8bvy4Lq21Z/QVSRy3qk+G4vGkSpiuZxECZH
         IdiRRmHjivfvq87YJiqHeuhO/9nOIa+BcuvKSKIpNwxZwIaQA4q+cX1bpwWwchzjc8A3
         9BtK2/ZLq//ds9l0LU7L1GgoD2EMFp/288UaLStxd9VNWqgCX2AeH7bpaZzqPS1GQzpW
         +8Y1ntb4wxHZgUAH+JerRSzXB52gSJ4Lemwb7MEkV2taimm0yZu5V/49QCwD4koxPohj
         hjjGQOi8dTNCR03ckH4GEQ7h/3wqcOpLK/T41O+HoKqyIUrYTkU08YF42WPdT8WKqJCi
         FhfQ==
X-Forwarded-Encrypted: i=1; AL+hErH0m7M+lGMvhaeweLg0vbDL29zzBJA/SDwxXZ/Uu/dem1TU2CpQ7AlfKyUrDXy7zTlgyhg7NeI=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1PTDUAE7j1rRzWXWdnK26R8q2rBwyC6nTsQXavNXfEBt8fujs
	0YiYt1gDlZ+kHOFPBXCG6I4n+VCGNkBVIdGRJCil0zO1s3WpBSb38dg4oBQh8xY/lA==
X-Gm-Gg: AZFdTZclSXuBQe9X9LWqz73DLquMOFoQi0OGjia9/lLiLsIaZbt2lHlbeNeol//XXlb
	c6T42Iet6pLpilj1oTzkjXACRDDvVfs2oloOou8Nh/Z0oWrfcPPgNZauWrLGlwJtXRrjRJjHhAc
	cwuZzcgr8K110T85jhaJqaEV1wtHqWSD3RBlKl1kkISGkjI4/jhr4R9SPpNBJAQqXflfd4Kd91t
	BoN92wee5ONzabR9lKr7p6qhJcNWeUVMvZVIS4VrfFf+fozLNqsVHi8i0DZpliMRj7cJNaQOsFY
	xlrUmk7cD6Cy5S13V9C/86yInvJqfqe1XJ1rh95VEupVUs9GjEaMcRAPXMXJsCEXNrbUqcrJ+ZG
	itGwJC4mXVUxSRJdDGMY5Y6XoYV3pj1yhfjZIaFMWkjynm4KREfqDNEMH9iOLQELfN0c7LlanYC
	YiU3/S91zKJLrzo3Waq88w9aBceq1ToQGiIRTx3JpeWSXK+hAxx4dLgg2Ape1W6v9MFgzVwp9VN
	M93Yh06/Jy4UG95VntN4vX+Us/b3r5CqgrmAHzrVdc0Udcihk7Qz53wRTpbgOJaUMeZXbDeETsX
	CG+XPsbSdPZp6N3Urs75kcYZHI8S8q3VMsJur3dgo2o2wUkWVCYwgDhvdtbX1oGOD35wOXIuT7J
	ytlX9T1LQhc+Lt40L5SeLhly+Npz5dv11w3jTfqf51UDs+dT8yMfUISfYXnjbn7dHTZ7mHsSTnw
	CHIsqG5pn9DoJ6R0tcDIT37WA8tzi16ngWTVmPmXxkKfNYMpFjDyv2eT8PFJTZP/KBCYagBO96w
	CBAyrMZhOzJSNHdZhSHxvImFr2yxg+0jdtpgu7yiXRnQyjU2osb/ypVMJSwlVoTzlTI5qnByUt9
	gpEpJ3g7lFWjEs/Icnv9ip+CCi6N/aFaZCVzN66kTnkSxMfb2+Dmceo=
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id a640c23a62f3a-c59ea5fbdf1mr393572466b.7.1798032411858;
        Wed, 23 Dec 2026 05:26:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:50 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 12/14] wifi: ath12k: encapsulate a TX frame once when a TCL ring is full
Date: Wed, 23 Dec 2026 14:26:31 +0100
Message-ID: <85f03f0cf33f9c1c35debdaf29f64a44ec4aed9d.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132654_165025_2FF62DEE 
X-CRM114-Status: GOOD (  11.51  )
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

When a TCL ring is full, ath12k_wifi7_dp_tx() starts over for the next
ring and encapsulates the same frame a second time: a protected frame in
raw mode grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS
control field the first pass removed, is taken for a non-QoS frame and
loses its TID. The first pass is also counted in tx_dropped, although
the frame is sent. Only the EAPOL encapsulation is guarded against a
second pass.

Nothing of the setup depends on the ring. Do it once, keep the TX
descriptor and the DMA mappings, and repeat only the ring selection. The
guard of the EAPOL encapsulation is then not needed.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 43 ++++++-------------
 1 file changed, 14 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 1d0ea8870adeb..12c8aea075b66 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -128,13 +128,11 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	u8 hal_ring_id;
 	int ret;
 	u8 ring_selector, ring_map = 0;
-	bool tcl_ring_retry;
 	bool msdu_ext_desc = false;
 	bool add_htt_metadata = false;
 	u32 iova_mask = dp->hw_params->iova_mask;
 	bool is_diff_encap = false;
 	bool is_null_frame = false;
-	bool eapol_encap_done = false;
 
 	if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags))
 		return -ESHUTDOWN;
@@ -157,15 +155,6 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	 */
 	ring_selector = dp->hw_params->hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
-
-	ring_map |= BIT(ti.ring_id);
-	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
 	tx_desc = ath12k_dp_tx_assign_buffer(dp, pool_id);
 	if (!tx_desc) {
 		dp->device_stats.tx_err.txbuf_na[pool_id]++;
@@ -263,20 +252,11 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 
 			if (skb->protocol == cpu_to_be16(ETH_P_PAE) &&
 			    (skb_cb->flags & ATH12K_SKB_CIPHER_SET)) {
-				if (!eapol_encap_done) {
-					ret = ath12k_wifi7_dp_tx_encap_eapol(skb, &ti,
-									     skb_cb);
-					if (ret)
-						goto fail_remove_tx_buf;
-					hdr = (void *)skb->data;
-					eapol_encap_done = true;
-				} else {
-					ti.flags0 |= u32_encode_bits(1,
-							HAL_TCL_DATA_CMD_INFO2_TO_FW);
-					ti.encap_type = HAL_TCL_ENCAP_TYPE_RAW;
-					ti.encrypt_type =
-						ath12k_dp_tx_get_encrypt_type(skb_cb->cipher);
-				}
+				ret = ath12k_wifi7_dp_tx_encap_eapol(skb, &ti,
+								     skb_cb);
+				if (ret)
+					goto fail_remove_tx_buf;
+				hdr = (void *)skb->data;
 			}
 			/* Firmware expects msdu ext descriptor for nwifi/raw packets
 			 * received in ETH mode. Without this, observed tx fail for
@@ -398,6 +378,14 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 		tx_desc->skb_ext_desc = skb_ext_desc;
 	}
 
+tcl_ring_sel:
+	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
+
+	ring_map |= BIT(ti.ring_id);
+	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &hal->srng_list[hal_ring_id];
 
@@ -422,8 +410,8 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 		 */
 		if (ring_map != (BIT(dp->hw_params->max_tx_ring) - 1) &&
 		    dp->hw_params->tcl_ring_retry) {
-			tcl_ring_retry = true;
 			ring_selector++;
+			goto tcl_ring_sel;
 		}
 
 		goto fail_unmap_dma_ext;
@@ -475,9 +463,6 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	arvif->link_stats.tx_dropped++;
 	spin_unlock_bh(&arvif->link_stats_lock);
 
-	if (tcl_ring_retry)
-		goto tcl_ring_sel;
-
 	return ret;
 }
 
-- 
2.53.0


