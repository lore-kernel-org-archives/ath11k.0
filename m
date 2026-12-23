Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5231560A2629
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t95oX2ol;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rxatdP/w;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VpL1ydMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=; b=t95oX2ol+3rzWM
	flA7ba75+Y8XdoZdn1zStv0MnG7jqH/GMDj2lTDnOvL7eYhyOSnx9Dyr6WEEPhuJESKV5VbDCb/k6
	AFLV2t29bw+KWLGU7nPncsuLEqFEDUaZEXghX4r3DTrqQv549IxJaMyNOtktJc2ddKPm/P+eMQi/E
	IZ1yHWY9gVqegfeNqTYJwd7sxXLvMvrt8KjetXPSrGcYbjnVK2FNadkdO4wDRsS/r+3SWYCobbXT+
	JcCOdOaOouTLtuxkSlDUPbrjHpImSYjBXhbTG+Vt7a28HqHDxYJwNE6T5lJ1nbMV8smNqzqdohDAY
	RKaQ439xJTSxrJISvESA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbX-0000000C0Yl-3eHJ;
	Wed, 23 Dec 2026 03:01:27 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbU-0000000C0M4-0V5t
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:01:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=; b=rxatdP/wQd/NrFtzuRAj5ow2kL
	oU30mq5aM5/diSbSgy+Q6Xg9dmNb4JK4XW1m70by0xgfMguj1kiijD+OlakrFeT6eTQjgSvBbfUkW
	YoEpvsuJ7mgW+ikdRgo4ybxOmpVQ2S4wJAiA2G3KOzg9Py4RwqRIBE1adBj64B+M3H/Zmx6tk0kER
	2QyEJ9nFFzMPkcU7yeAvDC4FgDbukp2H8pVIknRDlt16Z94A33iIZtZM4JP/eSQpyv8iavSsZkSN6
	53lx98u0lsgVRnQ5DM6+tzFJiA6C2C7pM3FAt51oZ74JkOoaq8U+Q8bdWPwf1Gw2fmfG+qu9ri3lm
	Co3c3CxQ==;
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbN-00000006zz0-0SzY
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:21 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55e785b41fso224063866b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994875; x=1798599675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=VpL1ydMq6q4ByNwIOKMrdhIROB3H900cndDKkrQ0jOmUZRQvUPd+0aELJkzId6xyJa
         YrUCOjznT440sE0Uny0ER0LgFMDA2bgyxPE6yNXnVBiqEpx0CuWe/klODL1W3RBjZeth
         lP33HYaCsShXDLBd0v/s2pqQeZEftb5/NKjCVA0x16hKErtSJwDUwp2yg4LuC/XnwFjk
         TseHMnpA6KYnnCa/zzUWT1YHOqWT6XUbw4dwEcPMG3/uFCJXllTw3Iawp84NSzha2y9x
         LHa6KcQfUyjMfVr1lPmImfiYXAbJk3IK3YsWjx6T+3mw3Y5y7L6LMhXjWvnUwkNml71/
         Wxag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994875; x=1798599675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=df68tB0AdoGZz9HNDWg1G/UD9bxexD4iC62YyK6PVdULF0KDjjOq1S1hfYuAyvA9V+
         qqGmJh/rnM8rptJz5awPdswpcHUSuC9Pshi+2nn0HRCcrY5wHfTEL2Fu4yH7id1E5g+a
         cx5ljNZ0ZPVjgy9IeGgVIObO0rq89gWL94oHJg2XOGvx3qZVVLQ3hyktWSbSnvAjMmED
         D1pTDst/BE3FI79t2ftZ5ZBAQPSSRU49IPlxT+ztyhd1mMxlp18KXR9bhYXVS8+e8YzO
         4cGTPdH31RjWx1l0abgy6+ehg4XzfCRUPhY33cL2HGKPAvIr9OXNcza4UcOPBGvN+RaK
         O4eg==
X-Forwarded-Encrypted: i=1; AL+hErG2m5d+4vERVJRJGDt7F9vUyWV9hkt+zX7Gcd6PemSGjkr8H8L9LILQaNEm1ceIPYmWMOwhY7E=@lists.infradead.org
X-Gm-Message-State: AB4q+uG8ZTaKx9I8nCgaTZtIzsEc2h5x0maEAstKRNv/D2cyIsG54/HU
	WQKYV1PzA0wF3LBZegrjD4M8vhIfvmgbBi0nSgTs+2BRU8IoXryqRlyfVF1naiTwqA==
X-Gm-Gg: AZFdTZfjWgMhceiOiZSkDdsjtVeZVksgjuGbCxkX4hQx2AfxwZft0+0xy1K9EEBGtMo
	F2ituAlXFoJZpz/CqhbrCCMgWc+wxjKohG6PT0UwcDu/lnGxdCwt5QI7PcCumPV8MQjcgw8wFNr
	qpE8nTJvHW7nIKIqiXSlmUZFX7Y3MK+9nwnyWFlJLV4WpMqk4dRCZQGV6990x+KVy8CsljWDyyA
	4ft0u0j0G6/Ar0/exbA49LVRsswCybZ2FU54Xlnn1VGtAl+uaXofNDXQZ8kyB+CNPSssQFko14Z
	7x1ZFnysbrSg1LiTndQS4EpkLdJevkna+Ys4Ef9a1EVUf3AZGYXQtDbmuvAOfWM84jft4njaBTH
	jsoCTsSNy33KsB04XYvfFdXPnLBx6TF+B8oo7L3tMzDCFPU3mNTtJq9i1X60/ixhSMFU0G1H8Dh
	hOR87DFrBEuuyOfgpzQ13yOkup/hTMgrm5KpzpVR++xuMtX7vU0AGiiunCM+GSIkco7sP4+/IH6
	LeBbz7Ik5ScbCkp7aH/Qfd8zqwn5uxpHd6MMQpwR+NV0UTHOXhIp4oQHAfVoCpVmZCGHuoiASHG
	KpT8vhHYZjzXXZ5AYNyiLUh25XYMBG75wxdRjeO8bc0M8Moh6s5gWGDyPp4kIssaqJEDZaJJ9Af
	hZIrhR3Jf88sNaPxwDQ3rvvZz/yHZlKNAEZJNDCXExp16je2B9+m4/MtRBZYusaj1/cs69LKXyG
	LPFfZx4pdkpjLC/oppYCgp6WuUaXIZV9xcBXEasPlsuL02VhlJlk4mGvxi+A0lYB8C+QxVf+8J/
	srQeVI2mbT/WkoDk6BG4K2APKsK0/qXSk49DQoM/C3GqGjCf5Y5EqvGajzoPg63l3tkfwU4gXeO
	mly0P2xi+kVDpFoLo+DB8RP2oz/cziIO9w==
X-Received: by 2002:a17:907:94cd:b0:c59:9aac:59e9 with SMTP id a640c23a62f3a-c59ea5d8262mr292033066b.2.1797994875205;
        Tue, 22 Dec 2026 19:01:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:14 -0800 (PST)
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
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Wed, 23 Dec 2026 04:00:44 +0100
Message-ID: <ee657738cdefb2e48e872742df977291eb9b8c0c.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030117_166469_55363416 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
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

The cookie of an RX buffer carries a 3-bit pdev id. Three RX paths take it
from the descriptor and use it unchecked as an index into ab->pdevs[],
which has 3 entries, and into arrays on their stacks. An id of 3 or more
reads and writes past them, and an id without a radio gives a NULL pointer.

Skip such an entry with a warning, and return the link descriptor of a
single fragment.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9040f0d5577a4..7036e37c1090a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2806,6 +2806,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		if (unlikely(buf_id == 0))
 			continue;
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "frame rx with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 		spin_lock_bh(&rx_ring->idr_lock);
@@ -3991,6 +3997,15 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				if (!drop)
+					ath11k_dp_rx_link_desc_return(ab, desc,
+								      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4285,6 +4300,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, err_info.cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, err_info.cookie);
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "wbm err buf with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-- 
2.53.0


