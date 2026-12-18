Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6035260A2612
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CRNvqD98;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EE1UcezN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=; b=CRNvqD98iUXzNU
	kVSL80+1pyoiAX4NxZjBfclFqlj1bWS43R62fmQ4OUzkRa5LFIkFjQ4KREIcEF173Rs8GTTlTPw4J
	rWQHDKUzC+/qOm/WLwfOx06hTDLyF5Aql6DsE58qP7yDS3Ni3gExDEbGNRQTZW5RMvn+NYiS1NiyY
	ayCXDEDWTlnTWn9ksvYugJxj0y4rm9bqPARnZycLQfN9s1odVIf0Qny3A+36QQnzAWFHtg78foiPJ
	iBx17XWMnTM/4M+OZKYu3klbnmQy6xhfFK3cl4bF/RnW9IAMmAzVX+SVKT5FLiV7NeKJkp2vImxfg
	aj7/CvsEgcc5WPGtx/Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWG-00000002H0G-3b7Z;
	Fri, 18 Dec 2026 11:53:04 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWC-00000002GnY-16nq
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:02 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c567aacc198so314325266b.3
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594778; x=1798199578; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=EE1UcezNP2wSNb5vLDpXqardRU2rFhsDLlnUenFfdS2rVKwyntWloEk3fo4hN+Rj0b
         T+q0Uxwk8Vm7TFtQig4Cq4F85N+XaPGd0QAha5SqWVMWXc7GbWi6D7PL0uG6d4MtRX9i
         2RImWi731LKWtRCjAn98jr2jit7BbpRZEr1UJb4SbcUs4ubTIFiNlLAx0vhCyaC9mqdW
         icvNWoZTI+xjXB3XgjBNqSiNL9o2nHI6FR8fZOaf8VPGShGbAwvyZaLe72RUPKvtEnqo
         U3V87vNrkrhSKVsyTI5d9Wp8husx4PZ4yTidmldhsCNugqWJWbJp7DstzdLDBiwlDHlS
         mehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594778; x=1798199578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=vymeMvlD2ygpxuc06+7hWy01kc9g06kIBHV8tlvACKaexVRlXrm/4YPYpCk0krJbLK
         QaFEh+uhm9NsrRmUoG70jldSOxyHc8mgFSvG4BPEVxn21YGO6OPEhxsd0dg1DSVOzL9S
         q22LJhptP2sVBJcFEOFvkn9Y0wfi2HrRdaWW4GrHATenDoS/q0UkBDcK8cHAtg905HOf
         DQ5eXWC0vbt7ddEKM9Ia9AsvZEPsvDJ+ejDTIDh5jF8C+Ahnmmt+dKcTuaTsJJBGhygS
         DCqKQ3ukgUmdZL/ZZwW/jEYsgs4CpTWPgIeXHZ7NMhm0vUfJDZ+F9aF6kmtt0JFZLEjX
         97OA==
X-Forwarded-Encrypted: i=1; AL+hErEGhqooVrjPG7c9MbSBNNtOOmxN+ba6J+Ik46Iyoje9qOAxYYYqjluUBNWJeWWuTtcqFPunW4k=@lists.infradead.org
X-Gm-Message-State: AB4q+uHW9LczlbRAEfUqSuCqX2117ZDOT2zpTldeOO2amui2taMAR63f
	QE0/xQlRH4pSUB9jGWYyuhDVtdi4CCTSv9csA9NKxW1+79MprNRVdyiNY1L6oaolCw==
X-Gm-Gg: AZFdTZdIHlY8vy9xCzlqRxiJQcUDvSEzT5j3y/Ksr8DpBMfc6UxGHs1uFGDnLvW62dO
	kGZZBh99ooOAvMemEss3uDSqYNOEwxwrpIRHLVuCSlpHveFD64jiHf1mGfpVvE85gD9QpFp/9x1
	8STJwg9hIdqK5/L876TDrhMpAsZSPwMpmySOB9jpouxCZfWxn9zlMDGtCYE0dp/FT6B9rB8SejD
	xmYCew5QKjyVEZ+7RFiYbnNVG+WVcLunyqgPiU9OO8jnyfp3UcPPtIS1QoAJgh2/eL3hzg13LJP
	70DVx2VTlc6h+CM8erS4UdOlcfI0jj/Zdr0a8v7E8zljYC3o/7lNkU/NfHXvAxKDiyFeOaGd+7H
	NbQKmWu1DFgI4y6CLe5mpDIcuqQGh5YBKp4i1sBwH3fy1hCqSnTcI6/UX6jr5PZUMNMc3xSfLLk
	8WUMHldnOS2mDeM32vucd9pJGFXqBo/i1M2iOOAsmN11m/muK0g9wPdFV6TN9zL1p4yWPU6JPaV
	EOeDNmUtC/wo/YeYa4x2BPBzJhDTuMpOqOCXvfNmDK2W6o5qTEIOJezzVmvUZ0YwIOArEHjf7WK
	tGGpv4wvNaddGZwwaTab2VpVyZT1tXlsWBBhCwLcXTpoBx6lgLc4IjZGQZqUewhY3ABjf9HcdY3
	c++wGe8pdcnirq0FlLUYj8rty7O1C3QN9XCEAozvI1zbm9Z4oPjWeH0nLAQRSdlCUK/QtKPOYcN
	CmCmYRPmpUMXS8uwjY6niDytPlCimQGb5t9KKiqjdJT2rT6x4hPk+FZ4ftoEk7e5B4AH+VCTB4K
	MlyLunRFBOcYAedxLUuwu+J4Ohl7zy4XdTWVcHoyidoEkoGd6HRvayGNlGiH882xs1ulCun7IDL
	VxvmLlsL5aAhqmRIRm1iPF7rdc2AmfM0+GM=
X-Received: by 2002:a17:907:c05:b0:c55:48e6:d65e with SMTP id a640c23a62f3a-c56a37128a6mr393992466b.34.1797594778170;
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 6/8] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Fri, 18 Dec 2026 12:52:49 +0100
Message-ID: <20261218115251.1475297-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035300_445701_F55C9172 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message. The host deletes a peer in
__ath11k_peer_delete() (or replaces it on a band change in
ath11k_peer_create()), which first takes it out of the peer id and
address hash tables and only then asks the firmware to delete it.
ath11k_peer_unmap_event() does neither: for a peer the host did not
ask to delete, the peer is freed while ath11k_peer_find_by_id() and
ath11k_peer_find_by_addr() still return it, and its RX TID queues and
fragment timers are left behind.

A peer that is still in the hash tables when its unmap arrives was not
deleted by the host. Warn and keep it; it is freed when the host
deletes it or, if the firmware no longer answers for it, when the vdev
is deleted (ath11k_peer_cleanup()).

No firmware is known to unmap a peer on its own; this keeps one that
does from leaving a freed peer in the hash tables.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..5f62695d0718b 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -109,6 +109,16 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 	ath11k_dbg(ab, ATH11K_DBG_DP_HTT, "peer unmap vdev %d peer %pM id %d\n",
 		   peer->vdev_id, peer->addr, peer_id);
 
+	/* The host takes a peer out of the hash tables before it asks the
+	 * firmware to delete it. The data path still finds a peer that is
+	 * hashed, so keep it until the host deletes it.
+	 */
+	if (ath11k_peer_find_by_id(ab, peer_id) == peer) {
+		ath11k_warn(ab, "peer-unmap-event: peer %pM id %d not deleted by the host\n",
+			    peer->addr, peer_id);
+		goto exit;
+	}
+
 	list_del(&peer->list);
 	kfree(peer);
 	wake_up(&ab->peer_mapping_wq);
-- 
2.53.0


