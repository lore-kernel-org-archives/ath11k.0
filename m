Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D9360A2615
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vMUaCcmB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ECoAT7RI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=; b=vMUaCcmB7iA8tw
	C2cidZEpPBls/vU+CwVKZIaePYER+zR458segIn1CCuR/Q+ODRcnKB/vnMv9VjorBXTSp2He96HdQ
	brCitJeV4QC5AWUPFDA4q3WySoomSW+t89j7UKGsX7Ht8ZevrPvzNOTDIvNxLluJQlfE31tV0ngqo
	VNYsG7SXufHrm2uT442VLOj5nyQpd4YXluDnMgHNLYZR5+a8LJVmcWd591RWtBXSlg5123oJVPmnu
	k/05HSP/GVANf1CpkYNLvXLodY6xz5sWF2izoWgiOjmf65elFKyachkmaDxVSMX6bZSFMowEEs86+
	HeLIcsfAthGcJOWEKmcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLl-00000003lmy-49VU;
	Sun, 06 Dec 2026 16:44:34 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLe-00000003lTX-4C8W
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:28 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3237930a12.3
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575465; x=1797180265; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=ECoAT7RIzzIe00PY9MMyFLfgQuzkGl8Arr3uFyw+zZeO5jpeM0s1VpCnvOwZUNQtdy
         /3OGoiVvAw76LSES0l57R9jmEwIZ6dOhWkTxcDBDWAtH8G3jfiHhcd1znXiWFVjLY2lM
         AKgBhDvzOPg0WBw24ZXje21MSkKjbgXgNQzFhEv2ckB6tDrxjGxSHoBd5G5zuv6e6XvD
         /qg8/nel5jnvCCV6DrMaMlLpyNZJ5n8Ljv7rCVKen2EoHqwhfsPI7kpGs12KZk8GLJRV
         K9jXCJmUZn4d3+0j+emzlzAiV+WUN+U2+0zj18V/bZVVwjEg+AaGhw2evRcfBOwtCMyX
         Hddg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575465; x=1797180265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=NjAxr3FF0tOqUnqzetvSjVUfrmGoNCN+DyDZL0qPHe3gYBzC7jyKXDArNchxJftDZ9
         VuZV2bc1iKHgm2MnEFYWf+dedSYdvZLT0w6CaXTXAU/5mzx+ke8wSA+0Dt2NhVRcrd40
         QTEDTAmEDHC73Cd1+nLVVYp7c9f5F9nFmtP+OX2bXv86qTcDm8XCAtu60d27Gg0YQqFT
         pEWePtyUaHHeR2lyZ6BqB9XecPtYEm4CE53eDPi6pp1p8e10QvS5De5H5ciC5NrG18Eh
         +f6S+djis4AEk4PxAhaGTQKZH0eNda43eDT1P1g6fc+BvCAajj3h5Dk7N6sN2J/fGnG8
         lXAA==
X-Forwarded-Encrypted: i=1; AL+hErFrcNld82r50sduxo5oewv+mBDc290OlKwIna3T5y+Z89pmlcQ9xR2bkVN25LvBM3uZt97FP+I=@lists.infradead.org
X-Gm-Message-State: AB4q+uGsh6r4E+djQK2mcrm1oFcZ3iqAXZALnR96B9gGSOEHBiIS9OSf
	lnfU3DjHZYB0g06d4qyV15cpEdlE/NS0JpHvZyqd+dxPgbJFSeJRPTs+8XmBQNeNC0hMYH1KBeY
	zVDHIkQXI
X-Gm-Gg: AZFdTZci7eX3r0RqCDqANh/my2rrfxXZfdMaOzJpZVakjvKC7a1MqIcVPHsuXH6b8X7
	iFdctN9YARdhI6V2JwTKN0aUK8xvft+4vjFJCTAKF0E9z/ArzPdcAoW6H5Ov0XQt8TMIjqPe8Iq
	rDPvUQAO+n9Vze1pg3BIArdh2nKSqZ8ENa8GWVc5F0WdW5Jo9OvELHH8pFpREnVrED6oqBOy+I7
	m2lPu35INmcoQQJpKrfq5C3Ch73Rbf1mFOhMA8jbFrbHTyptrAebWvJH3FnvAdT1Mdj4/fxAMSh
	Dmh2hZZhl951hp4UVpKlva5vxENTHQzr/HpfV8INaYC77MBhlnIUP/PkNV5L6N2MCHKQWJoeAgF
	RDuQdKLeisufgO5Lfpey8lP8RoH41c1MwHMOhVfA+RU9Z3Nr7ToKhQIsIuhHaDHaN3mnNSG/apq
	tEKK3qhE9VfzlFlm01ck2W83NykDw/+LOp2pW8G+wL6seW8X9NS7m0E7iviNPuWP1JzD2dub7vB
	tjzPfcxOOImccyRw11A9e769Ct1VEi+ljyt0LToAn2xFHb+VKizDZFjXJvRUAXaEhMC+gn8LSvI
	sn6b7z1arpra2VdwWnsg0Akdl22b8oie/2w4xx3yqJ9epQfTGuPDzZcIZ0MECfMD4wYW95+HJnW
	95Y3grJyfAvMMHV4PWpDbotukZ+z7iGCy0o7C1DlXcgqMPywsMr4MFjsDWzJYZ4vikY2VfT4mWW
	+f37V6Rt5jfxJl4X2Eed0RdwTd7gVkDrMIJbTav4fKBrzyPHFOyUf2KoHN7X3rOZYs+JKIFnxSg
	bqloXXTtHzcB+MixywX9bQN+PnQA/rzmTeD2r9kzBb93KefLhm34WgmVmzy6SXDwbNHtjxgMU52
	wtfuG3u9eBiXzxxg8fQ02Iq4vxq5hw+Ku+V/n6j7iRE=
X-Received: by 2002:a05:6402:c749:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6bcc0d6c000mr4819118a12.20.1796575465353;
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:24 -0800 (PST)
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
Subject: [PATCH ath-next v4 08/14] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Sun,  6 Dec 2026 17:44:06 +0100
Message-ID: <20261206164412.2654357-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084427_134277_6FE30C92 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The software cookie of an RX buffer carries the pdev id of its refill
ring in DP_RXDMA_BUF_COOKIE_PDEV_ID, a 3-bit field.
ath11k_dp_process_rx(), ath11k_dp_process_rx_err() and
ath11k_dp_rx_process_wbm_err() read it back from the ring entries the
device writes and use it unchecked as an index into ab->pdevs[], which
has MAX_RADIOS (3) entries, and into the per-radio arrays on their
stacks. A pdev id of 3 or more reads past ab->pdevs[], takes what
follows as the radio and writes past those arrays; a pdev id below 3
for which no radio exists gives a NULL radio. Either is dereferenced.

Skip such an entry with a warning, as these paths already do for a
buffer id that names no buffer.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bd4b72da47869..b7483c5d40adb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2798,6 +2798,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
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
@@ -3983,6 +3989,12 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4277,6 +4289,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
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


