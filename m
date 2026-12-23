Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C513F60A2627
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoZYp9q5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=TPAy8xWc;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZVM4xuKh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=; b=RoZYp9q570FfY7
	L617loYH0bhNqPkA0vH5i48g4A7RS7CKtk8T0uQny8+pm2gh1g5cKkfDzsjKLut+Wmv/oI+TxJx2Y
	T+/3hy1T8JdA1qsOTZ5M5nL25/hiHBDTCdusMynRTNP4ow7T5OOuK1iXAevKuNvAOX4pq8mxOiud3
	G5mIjm2QE3shsFN3X09Pxyjo7hvYn/AxtD6JpYQQskg5KrC4qrtPMGH+Opd7Oy1SZTNa8BfffNXNi
	cuLb+yBjFwIDX95FrIyrCfB0/bajy+bwF8wFqfGDTyKOPj0xBF83HCsNmu3DBVMvRfeMwJk7qcoe7
	V7lcU1DnOrFJiKX03Y8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMg-0000000DTQm-11Rp;
	Wed, 23 Dec 2026 13:26:46 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMe-0000000DTO2-1rYT
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=; b=TPAy8xWcqWS9v4g5fGM5Etg/0/
	oI96ZiP+UbQU8RhA0qUHOuR+uOMX9i7TE65QSp0SPduAcb6IfNtZQFMaahinuWGTPf3RrJTuKQkK1
	xNHHdE72BzYRfYRHyXGwkXtQVLWbMNOCW967LQztfStoCHeniK8DR24jRrAxHAGa7FTplkjgCRHBx
	kLC4L1l8mdHNRhBc099kEH0OCHxvyuWvSwLHToh2AQvPi2JM4RahjzAIBE56imkl8tYMhKmNy2sAT
	+Z/WILIBm3U8JwGTjBWZ69IU3oPuhfPQ62Bs/IFtqPMJ/aKVHd14VZAyWpcDHEpFCJLyXXVzuKFVa
	mEoXG0QA==;
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMa-00000008LTP-3trb
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:43 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c598afac7ebso270855466b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032399; x=1798637199; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=ZVM4xuKh1l1hCJLbNfefCAfTQKmVbNAXZtA5rUhgHTXhAaqoWaFXd+SxJdDqaxfCnI
         ZvDJEafO0eM94CszFdWxTWhvw+XVjzpfAcPM/D64rNVTdWeKc9x2JSad7GXT2I3WOAr/
         7MdJiDoiQK9vaXgQbemIQVu2hMkCuS2bPuMWzaMCh7Q7Qf7d2qFaRIwINrIVlylx92UZ
         5zacfQtliUrKA04YeD+t3rEW+uR1dRLBDgKHkJ3IyGjIyK0tb5xRGfMH7FBLa/Pp/ZfE
         hElOvem71KPOJDGcZ6Y0lBBRHbqyhs7RV184VbCdmhb9BLWuWu/lb/W+ZAH+pn9jq0/5
         LIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032399; x=1798637199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=SkaR7Y4BWYH0gTZxLRf/FO2Vrr2wqL7L8kVAdKbWmJorSLi6tYGU3Wha6aJz1VoAaG
         luEFuQ49WtNpgBqBfP05Hvd/xmFfFHVkU+RBDAgl71xsUadNaB5J+sDGmgA6OOg/c+Of
         FZMFmufzaQYyzs1alihWotK+5pkb9qAANdZXaSO8aWpSSfhybYgkp06X6zANAnAi43s8
         me45Qe5pYXjZBgTOKPQ5kFKA1bWy1FT6oXT8VnPVd5x41yuvEJOVjXqCOlFKkbODWnW7
         zhwy+/Rl9bD9qoJCNbYeXt0uM0N63BRHzJY/rYI7IN6x33NNMFK0YJOlsSjPG6qeve53
         OiPQ==
X-Forwarded-Encrypted: i=1; AL+hErH1DtbcZ53C0TPtP0PDogPor6NvsOFc8W0JmNlMqYxlpR5btKe8ExkC9+5ec6qu4eFVQfEP/0Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uGye6O2KtN0ZO1qCIVG01KVKVL5XOsU7DIb99YGaEAQUYBSAUgK
	iUDZGH5oYD+JnkiulliBjjbWflYjlMwKEdEuJUwd97+aKRnnb8Rj7gixexVbiXZvxA==
X-Gm-Gg: AZFdTZe+AMNScf9ZcsBA/I4d4mGXvm7Tet5bqF2ceUwLjIIupNJ7iyroPYyM6pQr/pf
	h3HtpYQMDkxfV6bsVYGCh+rhSxKs7eIEtnu64YNfgbNYWrVrZ+0pxfP67Ejy0hPdhYIiyrASGcD
	ctV7IyrTlBQLiJ00qevx2ZHBgQ/e+ae8JYMg00DgKUwPiXlS7XdssgucTxjZapiWCj91ZrYJ4n2
	mJeqL7Gua5JVrknu7e8vMjawjyBpBzGBVl2GE2ooidOAUQSyMbNM9HHhj59tnnC6d3v+uKOGKc/
	hQs8EvvF9a0XMaTtG8+j1VbrnltUlyGz4RtB/kIRkeUABqyzaKgJNvhaiNc70rgUyW3U2CyhXPj
	i/W4efz5Aq4v43KRrojJTJR4CfQQk0s3oFv1j+TCmbLRIJ+Ek9UHDTOZLHy0kFr1mR1jNu2dbY8
	2sxXo31jGpqw6XVGUtIZEaO8PrB9wRQQ8HOx2NptruZy5g0+pKLjX8xAzZcGHEu6s6lSlpYWRgG
	gukNcG76Cpk0LmH+hQh3NDcGqXdRm8O5N9aqtRbGvfEl+l7jKo/TEfuIsED/d6q5+g4kyL9U2yt
	6uvcBHcg7Woral6+TOOTE4MWBemdH6MLhogs1nkAnShPp4KhqeGsKNjxerBN6aY/IKMf81dhxT3
	zHAuD5XvmKS+B7JwFy+IxnNWrEe1fbMUfS9XjCDfzhSMlb3CelF7BhHhW6kAtOe+8E54YgY2pcB
	QgYC1G0EBbdG+uPcO8ZruowPu5lxk/t2DQcixVvA22ypRIqVCG2iHalPSpZOWgQw+iF12VH2Wxk
	LHs+dStDh8QsiEFlpPNP9qehg9NtS9v401WpacfH/Ym5KsnCKn0mvH//ydQPTumaSQXLZH9vm95
	pwRsgSBYFbm+URN7MZLjB7Gur0DDaCJY/g==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id a640c23a62f3a-c59ea811a9cmr376416766b.27.1798032398944;
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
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
Subject: [PATCH ath-next v2 03/14] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:22 +0100
Message-ID: <63567bba4ffec7c83378dbac82abf8572093e271.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132641_187725_D33F379C 
X-CRM114-Status: GOOD (  11.76  )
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

The cookie of either kind of entry was not written by ath11k_dp_tx().
When it matches a frame that is still queued to the hardware, ath11k
takes that frame out of the IDR, unmaps and frees it or leaves it
mapped, and the real completion of the frame then finds no frame.
Qualcomm's open source host driver for this hardware generation (the
WLAN host common tree on CodeLinaro, dp_tx_comp_handler()) skips such
entries before it looks up a descriptor.

Skip them before the cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5d21d57015916..52154939cb056 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -726,6 +726,15 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     (tx_status->info0 &
+			      HAL_WBM_RELEASE_INFO0_WBM_INTERNAL_ERROR))) {
+			ath11k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    tx_status->info0);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0


