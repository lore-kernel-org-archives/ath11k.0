Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FCB606A333
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fMIpbDuD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=cpV5/RpW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UelyLrow
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=; b=fMIpbDuDzcypg9
	RvTK+/XluCNb3Z0SBSe5oreCXjwMXIs8dtdNIOmpA7hjHSq6Mi0zj9KngDYMoRKk2Ag2vlADXnakR
	N5w4tVL7cnF0r1pBNG8Hvt/LNbZhEjQkD7PL6JgqyZ2QdLGRT10Yqpw/rU9myyAroamaXM3khAMrB
	XFfi/8RRWXPs0mKm0Oxg6InxbWpDfn1mRBn26jvatqTmlYo4G3E4B3nCrzRfThPH2YlezEEA0DivF
	piZUJ5v2prbLX68+HuP3Yp+yW+2Sh1EpTEfmJ9DOCnWOhvOLecdIaOFJnxG8GzVS9ns0bxM41r6yw
	g9+MFlQfYVKelexPe9Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLz-00000003mNG-3JYh;
	Sun, 06 Dec 2026 16:44:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000003lxJ-0WML
	for ath11k@bombadil.infradead.org;
	Sun, 06 Dec 2026 16:44:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=; b=cpV5/RpWAEsXeLhIEiSyEXDFWA
	RahHdHH/HpOk3JorRd0SiOcvswvBjn7ckIlJIwIRsIp0RUEkA0B2hznlATanfSrXdDJVkQNZuESvC
	y0kGp8BOA2cdz7NQCY2e0YjOR1wcTh7snl+58exzIM+8RYSwfoqLFfUc7uxX9LZbxcv4SWEfbNxZC
	lZM+3HXNj0vhfKqcevSnXdcRrp2emo2egolxu6DQYB7RBY/JhcGxqnYcHZrH4o26ZrEKyBlBdmw47
	LMVdNfQY+2k0dxMaTRd415iXiKFk0kN+A8ZFaXqhqLgLmXgery+R0OpicnlJzyPE03DMIcCKmv3zH
	ZAz1IIhA==;
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLm-0000000FhiP-0ynY
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:35 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3205844a12.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575471; x=1797180271; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=;
        b=UelyLrowB3lwg2/Wm0olKtJDdXPPhHxw/RZppZQOyFdQicXMSg8MiI+9g2ibgTLCTG
         xQ/OVkv1UtPB2W9o7JGknbOEZfBYtvYMuIBp2WZJKTT1KxUP339xpcN4TVt4EHKjwsgL
         nz9BwJVsrlFCtbtWcZzc2V+qDtFiv/7+3vM2UBJriXbOU5EfGaw7q2De8QslJ3xHEy3v
         UNo2o6z2r4i5gOPltnALX/qcd0UA2EiaaKkylHojX5wv2Nhrs23D9rS4OrugXZjoDmsE
         J1khnFTFLrkzgU+LjdGBcsNOimW5RE8bLAzrdzMe7jHKNKX5ymeN+IhQTZgk4/v+T6Gw
         XJsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575471; x=1797180271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8Q+/mHUOe/G08Sc4e7KPmQqUUgi6XYEBKGMHjhpPyA=;
        b=27f50KERGs60SWLmGhS1JwGO0LRhzV73DQp8UH+Ug0hcIKz5AsCgjt33yQ5GO4/tbl
         OlzFRp0oU54202DK9g7FZKJpuSxnmBTQ/MPiFNolFlKyAjbKLh/RDixh91iCS+K+xaGB
         c2V84EqzFLnFDmIi/4ETyF8+OP5UeiuV8x2ocSVTZJGHJ+PJHhXKsKS6kpPr1CRNJYpY
         8yrOQXdrjx1y8XulF1qegTZeHcd6GI8UbWqBX6NRFbxoU9qtbt0t7WJI31Am8awUFFXF
         Qx4/vdWLoSrtkO9s1UOk0n/JWJ9BczvACTYOBKwSCncQyLxz9XbXbEnhy3hKHT0njCDY
         m1XQ==
X-Forwarded-Encrypted: i=1; AL+hErEW19Eq8VdMY//j0hktIUp5TixB/lDaEC5i2xH4bGUr96Qapaur2IlwdzmTRb9sejfSdbCc130=@lists.infradead.org
X-Gm-Message-State: AB4q+uHsOqKuIUvzYJZKxsH1XA1YUA6BpTU961ALzyaeYfcY2FJWLZJY
	zAYtiHEjy43zXxnUpkoa67fwj7F3U9uAv/rAiBgOA8uBn/o+GyW6fJmCv0RYAqaX6A==
X-Gm-Gg: AZFdTZdan6xi0LSZSdwJMns9+zzrKBvVWQjY5kxJNBgpGJURt0EQzd0JPPKZtHuVoiy
	HZ3b4F+24mLKYJYN82cvQuevQzun8LbwtSHmjemMa5hWU5OPSt9Hcj+ObtJfz1gjL4AFG24FhCh
	88N2Aep/aeF9rwAKU5bX42wJFr5cBOLii4HcZNF7wQrIslphVjsA1Ds+zTz+ZLqJu90yEHNCMG2
	Suen3nhe3EixMEx67Ni5jeG72WcmX7W8zGfL/G47yXuG2OTeXO2Kou3tF57CGuJyTB5Me0N8UtS
	WsNcDDsYNcfPhBCqttELTrYkVLCX4j4utzByVzXQbX3smMQQiMNHP/4Ei6CDiS03HKLUhGPcnIm
	8MSIho0QDwGvMqXlYOA5OmDloY312AqRMdKKPRbySo4qjzEoH3Fl8+pUWqrDLuvWSfB+hwgIUQk
	2LxtPNi2EZze86niWAe9TiJeHJTXOPUpSHF58quG6bhMsB9ZYedpeGiXFQFDNsJLblMw11RzvHY
	DYJbH1JJS2O9mNPhjUKPx6JVFSnXg54Ui8+MABv6LIS185r4CZX/AERmEKs2YYuI0KCDO78xj2W
	uUrf6WCfNaNAimU2QuGVINZK5391WLrCuFXKMgfFKrMfiop00vw033RY2CM8EfFFsSbBkDSgO2V
	0wAQwoVHEyBXAeqLnT3OEqo3nHuxu/fCBQ7yaP+FfNwOylcA+e37lpsMX2A4+wEoOGajMHPB+mK
	k8aAm7aEeHJf2YT9jQREDj1qMLDfA5mBY7I1gMtQNX2//bYKvsyMz3lstN+4r3J3RA4/Dm8bUAc
	7EdU8PAs3KU4ELzQXLAdioV8XTb9Bum2CQY7sOp7qjEgGaDHBTqDZDi590jtcszEW52dLzu9CuH
	ZS9WdpB4oRcr0NSbR476SK1OW4ghlIWka2RO98G0VTpMRKlj/eyWOah9TzfSrG12
X-Received: by 2002:a05:6402:370e:b0:6ba:1e56:b7a9 with SMTP id 4fb4d7f45d1cf-6bcc0c589e1mr4514530a12.12.1796575471171;
        Sun, 06 Dec 2026 08:44:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:29 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 11/14] wifi: ath11k: check the RX error codes before counting them
Date: Sun,  6 Dec 2026 17:44:09 +0100
Message-ID: <20261206164412.2654357-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_164434_287080_48168DAC 
X-CRM114-Status: GOOD (  13.91  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The REO and RXDMA error codes of a REO destination, REO entrance or WBM
release descriptor are 5-bit fields, but soc_stats.reo_error[] has
HAL_REO_DEST_RING_ERROR_CODE_MAX (15) and soc_stats.rxdma_error[]
HAL_REO_ENTR_RING_RXDMA_ECODE_MAX (14) entries.
ath11k_hal_desc_reo_parse_err(), ath11k_dp_rx_h_reo_err(),
ath11k_dp_rx_h_rxdma_err() and ath11k_dp_process_rxdma_err() index the
arrays with the code from the descriptor, so a code above the last one
the driver knows increments a counter past the array, in the soc_stats
fields that follow it.

Count only the codes the arrays have room for. The handling of the
frame does not change: an unknown code already takes the default branch
of the switch that follows, which drops it.

No firmware is known to report such a code; this keeps a descriptor
from the device from writing past the array.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 066665af6535a..bf10f94d17f97 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4148,7 +4148,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4219,7 +4220,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4428,7 +4430,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 		rxdma_err_code =
 			FIELD_GET(HAL_REO_ENTR_RING_INFO1_RXDMA_ERROR_CODE,
 				  entr_ring->info1);
-		ab->soc_stats.rxdma_error[rxdma_err_code]++;
+		if (likely(rxdma_err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+			ab->soc_stats.rxdma_error[rxdma_err_code]++;
 
 		link_desc_va = link_desc_banks[desc_bank].vaddr +
 			       (paddr - link_desc_banks[desc_bank].paddr);
diff --git a/drivers/net/wireless/ath/ath11k/hal_rx.c b/drivers/net/wireless/ath/ath11k/hal_rx.c
index 75f7b8d8a0d79..e60a0d73a4d72 100644
--- a/drivers/net/wireless/ath/ath11k/hal_rx.c
+++ b/drivers/net/wireless/ath/ath11k/hal_rx.c
@@ -328,7 +328,8 @@ int ath11k_hal_desc_reo_parse_err(struct ath11k_base *ab, u32 *rx_desc,
 				desc->info0);
 	err_code = FIELD_GET(HAL_REO_DEST_RING_INFO0_ERROR_CODE,
 			     desc->info0);
-	ab->soc_stats.reo_error[err_code]++;
+	if (likely(err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ab->soc_stats.reo_error[err_code]++;
 
 	if (push_reason != HAL_REO_DEST_RING_PUSH_REASON_ERR_DETECTED &&
 	    push_reason != HAL_REO_DEST_RING_PUSH_REASON_ROUTING_INSTRUCTION) {
-- 
2.53.0


