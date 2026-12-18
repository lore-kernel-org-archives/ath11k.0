Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A752C606A68B
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSwXFmzm;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QFuFEx5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=; b=bSwXFmzmiZGuCm
	UT8lGwo9zEAYhx48O0oHIYC2eWeIkDkLuKJqY7gTNxY9feO3c3mdcHhNUCeuxTDtiALkQbczotQM9
	+8KPhSikuxnGUfC1ssBM9UN+wF8EYOny4uc7sbG8ztAfwUfVeopHH+aJxN+kxKG8HpSnxPaQU50oE
	WZw4sGmtDO5XlHv1iHPKkKpvj6rXg5sM4cPPc5h47W36EA9zZkvrbAaA680yKjfPySHHzS2qKTb/U
	0UI9xxiF75M31tdYEwxYBQh+hoo0LolKy07S/MjejnKV2LmzWjOaKjbuTsysx2x7HAzV4KzPS5MYX
	QcWz2f2oItS77XOnPsvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWI-00000002H2x-0Nmi;
	Fri, 18 Dec 2026 11:53:06 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWD-00000002Gpc-1ALl
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:04 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c530a7692bcso269016666b.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594779; x=1798199579; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=QFuFEx5kzbA1KfRfhUHZov+62/bpRzJZi3XiGT+fZ0BAzTiIIbrVIxX/0Z0m6cqLTc
         e8joOZSdsLF6RH3zn3Ovs+0TTrWC0wyZudFl6YNsitIukZoABbfwTSCozbqYKcl4dX58
         Q47ybekyQ7RXCkGi7DmHgtMRGEF/fnqo7BUYcC3p9DFjTYdIh7HM7vtShQNicyXyPdZE
         9CTd4gRebGFErp+noTh8CM/4gxoKmya2lV7Lu1PG9PwDZm9ZIR3r0jFt1Z/Pvj+k/iyu
         P5oMWkRJc6yP6yIUxTJvwjVdYceSvgoVXkA9UUNs1oxf7iOt2yF1wnqpNIwRGdPeNEd6
         xW0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594779; x=1798199579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=oTnzSXmd0IYxFDSBqh/hRKGqns6ZxLaMipqoGHCjZ9u+ZrOHQeyCrl9pk3edctiCRr
         pUV7SUgkIC7FaWY2AvKVkpXTiDjSaY2MPGwYzmvhvdEEMS3+9klI22W3kp8jZX1e9eo8
         r0pQTHMp628ceYodm5wCMC89417auVp0w7rfNoMAZ8aEzwVN+xh6KM70GVV0jZoqQelG
         P6Gyxipf8GxETeNK03vCGzGnuZRotdSMM+gKH8kBWuWspoA3EzcUi8DHmBfI0nJ537lA
         C5eFyecomNCdHAlwW3p1XHngXcExWGYAff6dPywR1o6SCzn5NpBW4/FLr7HV99tmW0LG
         pHPA==
X-Forwarded-Encrypted: i=1; AL+hErG8uN2KVaf2RwiKCEnezL2d7iWCThqLwNl+BXRHsMB4PZeGYfBGqYIyWmgjk71ng+kuodfli90=@lists.infradead.org
X-Gm-Message-State: AB4q+uFRR6A/Qu5Jqo87x9XQth6lDsZXi3fR7Pm6YTwlcCCI5HCggeqE
	AdfNN9P90AswL+Q19Q7sqzvN+DVPrSHhdZXYNydK9Ryezvltl8TVAKwopXqT/wJwAQ==
X-Gm-Gg: AZFdTZdXJHXrpZ7UC/fB68CIPH9uZao5JEjW+oNhzWJY8Kb/mtKqvDS3lg7KHvQC9JZ
	0Ai61rwBXZhDJZHnMOpiGo3nWZSGSE+07hSSiTuTTPWNLwbl9vCHzqMj3G5TboQ/GUYYEXJZ2mx
	HAyEc/s3xZ7d0YKFART2mTwxCfwbb7aS0CwYobPoc1wuiyfDOVmK9cIUVVJpfe+HZLNevgxObsi
	nbL7FI/3hdDfbzbVZ33FN3Pt26duzBOmTEPlmULqZ5J9er2lABy5MwuincYu61uWwz+WpsMATmQ
	JvAQ85pL+bGVWbO8qAcHOD02EIoAmqDeGcnSmnhJO/jHkoJQEympxJmn4OPf+VzwrqWN0t0af/V
	zG0ZqVM9q+ziQYBW86QNGsSGHtNMuCtxfMAtYheYedvMy1aEVtgxFDO2Crh7ixP0lHSS7e357ml
	5wIURGlu8KoaxpCoyGKMt8ihMdtlDELtTByECDiu3x+zICj2I2YTp8FXtADTS8+l+M/dY0zobt+
	A+oXvEC/9WdSY5sI9Lynm2HwqxN1UPnAIMeyKgwi68ep4PISuS8x5Ez85klH9wbQRBhTrq/qP/E
	XBHkZkpXqJMwdudn7eGexi4axzOaoBP5zWxZdZYb9/eDP9P14hlcI2hMiFb5Ouojmj4qy/TUvBK
	LGHO638QOn2wz+5EBGVe+b+PccbdamoWGRYZxtBI/Yse3nZnzDaVdOy+Jr6syGaanDrD9jyjosJ
	3LvzhxhbVwQ68/lBOGph597JNOCHaXjU5GYAM0H6ITLynG3lVMhSyd3CwfPD25pqUbB6DjJjauZ
	kMalVGu/QQhTnXjNmi1GQIe1mau/S13J9VVm9OUVjNC3I7isEpmQMFdWWEe9r5RRFBrDjLpP4ao
	2U3YsuEndNGqqL7HqIlbJiiC6afYCQ4vHiA=
X-Received: by 2002:a17:907:72c4:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c56a307a18dmr366188666b.0.1797594779219;
        Fri, 18 Dec 2026 03:52:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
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
Subject: [PATCH ath-next 7/8] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:50 +0100
Message-ID: <20261218115251.1475297-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035301_400941_5ACBB073 
X-CRM114-Status: GOOD (  13.84  )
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

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

Such an entry is not the completion of a TX frame, and its address or
cookie does not name a descriptor of ath12k. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. ath12k instead dereferences what the entry names as a
descriptor and, when that matches a frame still queued to the hardware,
puts the descriptor back on the free list while the frame is in flight.

Skip such an entry before a descriptor is looked up, and keep counting
it in the release source statistics.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..d1c9ddcc0d1c1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -976,6 +976,15 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			if (ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX)
+				dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+			ath12k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
-- 
2.53.0


