Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7B8606A6AE
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nI8iqCGe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uiCSs9d5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=; b=nI8iqCGewAPP+9
	251+73kZOrbjkHg4yHZiTM1CndCAwdEQYdW6I0PlW1SjrCeT/N3Z2ZeCBdss6zIeYvCNYUsGqYKyO
	4M875yvZuXQ0Xeh/THP8Q55SnzAXriJEnrS6mvq9n88sAjdmQRIdvNNsHcItZi2dH47AhGKT5WI2q
	t2yF7537yh3KXDftk1ClaW75ep2txiNh+CF3PkroHEM752lPjy9t6X4ZZWNhy4sW6diRPdKmCBShg
	T7Q6OdkJus1i64qJ0HUbF5DXisIydP+AmUSpmoooOjr+tEqpFvGxDTRKM+V/kxy8n3LG3cY39qr2B
	1s/4SIxBnEXKCJxNr4uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyw-0000000CbWA-16LH;
	Wed, 23 Dec 2026 06:37:50 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyt-0000000CbTt-0y9I
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:48 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3031436a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007865; x=1798612665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=uiCSs9d5hgiamIaQWKD9cHo/H3chErEgxouw2D9TMMapYdDOLRhx5Sfl8GJDEz0wgg
         bbj19LfONmgfoIKukcBu+Pc6zyTPVGPLVQjg1mkrAAB2TdO1XMbDzs6kQrHTKq+rIk8c
         f8H89a6r29YDzRy9TplrktsDKDiTgzAtfFjK9vCDiLRzo1f0RIZlTKiN+xpwB6QZfnaC
         Wy5Nc6x1CXnfL2ePd+uZZU3rDZUOsrEkndUbEGa6Ywx9+ClXtDG2qtd7fb6F0L0fIJ+g
         l+6rGRpiwYoHdEKdjGrckQI3pvxisqxzUus4qHYfiu0grSVZfMlhR/iGFqBngOV1UL7f
         gXJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007865; x=1798612665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=Yvh+75HamXbOGx3GnQBi3eUl2RHTVFlhEf+FL6FScwOKNOH2FYqdW5PuhD5RA4c+Nn
         otUrzMUJL4A9AKbI/xCRwQgzwJLaHbQGvpZ2BmeOLisDdRyK6d6hRu3xQcB3hrVP195B
         Kv03acp4q/5zeGk3fIpfC52MKVZ/LX6TsuprlJtk+2H7Cy+PVkyok2SLn+bUUSAng9E6
         xeuC0xhQyQzrnjNJO9XxuO8laTmHhriTIAsguaIJk/0ObnL5uC5msRJXfZRrVYzLWBpi
         6laJGfzIwrCddjHa/5FkmBK6kkoSeivBVBjofXHyW9OofKC/xi7auTJFHP6cpuht6R44
         fvBg==
X-Forwarded-Encrypted: i=1; AL+hErH1Ufb2goPletNGMtxGW5WdAmw8Ik5PG/YgEe7ACT2fpbu7lEqKNgDILrwGvvqsj6uVpGY179Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uFMNsmbsjVzsDiM6dCxvJaEeD2HlhVJDkV7VZPYERa458b0OAWd
	v8ecft5yTak9aKUliSuwxp2aEbOXVXnfyHOcRKblZDqShv3cLO1ZBklCl8QTe75iU4ZY0JMp3y9
	Hb7o7p9dX
X-Gm-Gg: AZFdTZfY3UfEJDrmH5yOBBzsBIeTLe83qi1VTOVsgJBIq2/zF2jq+TX8uVHl0NKsyVB
	SpidApoyR+4MMjv6zynd3k0uWp2L1x+y7XmowNIAkhtELC2HGtuE+LQPqlr8OtKgSYkKq6NaKYa
	QvZFAfcwZHWkzfNfCa2Yftdh/dQDbn2KXNk183lVdw0Et3fpid8TDV9B4BuqfUwj8ihIT3ZEhP5
	S3SBa0ZHFWq5YA6Hb4SZjINQSI2aBkMiUZi3rRmpXOY0jY6U9TU3K0bE/PqFi/qg6kDHwJu+WFB
	7/RH4PgjPJSa4qUlsgdt3q7LsIhQQeU/6Hki3D1rF2dqvlOvEz4ZO3kk1se5fA7n3L8gyLn4eOk
	LAHN4EfNl/wi8fOS55vTemScbFtZtfYik6WfuRYjBYNIR4Zw2vJAGYlK8Wtu/55t+7abC3RnslM
	bUVMsSvkWYecpZ2vvBIdRgK5DmrIYLyDSBj5oRUk/4tvCJN0nKzjRbjaOFalnqaEOVoHPXjIqlW
	mCrB5TMEiHAID48yW+zF6TYMwIK/cg9evkc0kojHROShRuEIkYSDQkHgIKGIFPmYSXfxIJZHAHl
	D1/eKunHppHvhCOsk2Si50cBF3YeJQXg/iqsZG2WCfezhDedKMhZPMVWuQrTI/IBdmDfOUMDIeO
	KmWoiaUauqEFxz2Kqxpi1uWJs3qILOw8tb0FGGWpox3ewrgTqvdNv7DctiFGc+K+iBoaOVTHz4d
	Oj94Dk+ex9lmEaC8nqeiXrDm+LwWzTrS6qpyasx/LpKHclxzK9v3EVL6JIhJo9l+tRX04P3vGZq
	FzPjMyL3DPg72AAyWoN/GFF9fBoTn+SgddwZl/njlXZC+x08hfJVMRxzYBud4A6e2555ac2oB75
	CA3r+v7CmqEGMW33VBsytNrLA3G8/EDuMw==
X-Received: by 2002:a05:6402:1f0b:b0:6d0:af82:896e with SMTP id 4fb4d7f45d1cf-6d268370da5mr3460462a12.21.1798007865292;
        Tue, 22 Dec 2026 22:37:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:44 -0800 (PST)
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
Subject: [PATCH ath-next 1/5] wifi: ath11k: find the RX descriptor again after growing the MSDU
Date: Wed, 23 Dec 2026 07:37:35 +0100
Message-ID: <58f58cb2392e0c792bfebe622ac0e085afa5f0e5.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223747_286817_771F753F 
X-CRM114-Status: GOOD (  10.44  )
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

When an MSDU spans several RX buffers and does not fit the tailroom of
the first one, ath11k_dp_rx_msdu_coalesce() calls pskb_expand_head(),
which moves the data and frees the old head. The RX descriptor sits in
the headroom of that buffer, but ath11k_dp_rx_process_msdu() and
rxcb->rx_desc keep pointing into the old head, and the rest of the RX
path reads the decap type, the rate, the encryption and the attention
bits from freed memory.

Point both at the copy in the new head.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9bb86a1a368b4..6008629ffe6a7 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1824,6 +1824,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
+	rxcb->rx_desc = (struct hal_rx_desc *)(first->data - buf_first_hdr_len);
 
 	rem_len = msdu_len - buf_first_len;
 	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
@@ -2742,6 +2743,7 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 				    "failed to coalesce msdu rx buffer%d\n", ret);
 			goto free_out;
 		}
+		rx_desc = rxcb->rx_desc;
 	}
 
 	if (unlikely(!ath11k_dp_rx_check_nwifi_hdr_len_valid(ab, rx_desc, msdu))) {
-- 
2.53.0


