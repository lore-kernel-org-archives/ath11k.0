Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94190606A6B3
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a3Cu2Gl7;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wkzKj/jO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=; b=a3Cu2Gl76tQN6D
	rfKB0ax0w5uM8/E3D8neI1Gak3O9Par5mstW0QvrnRdagVSVHRVj6EJvr4GYlGCCv7M1FG10nsGyR
	cCMlWBl724ga1rIauzItUOYR+OaSWEHzwI6lB5NKg7ZsbMQupUAdOZ69SfVx4I99nsr/q4hgcl0Ow
	VuvglBLP1pu05vNBpRtQF58fwhflpCKhfJOOmf+cbbR0Rr91yNZpfStHUVQjFJCxDK/ztTcjwjrC/
	PTu/iFtkQGG24KAu16uVId7k/5FOweydjO/rVrI9FkYa2HCmkEHFcWbJInETOylQhejLwG4H8H5Wa
	6bcHbb9SLfOHLLbPMSBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb9-0000000C007-11Tz;
	Wed, 23 Dec 2026 03:01:03 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb5-0000000BzvF-2wb9
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:01 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5552e47aa3so197218966b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994858; x=1798599658; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=wkzKj/jOlvIYnPNc0M9P6mHcesozCieRl0hR/auqE+gokbn+g1h0Ch0mdsSHDGko9W
         a5lg4u6epm1IToAwQ/HCqZNWsVIVA6pydZ0k0WZF76f7GJQzocIOdjS4GU4qA7k/ZXjV
         Un8j6ESJOmIb+oFrWUmg3aKkOtUX1mwJ/Ws0Kwasw6vUfZ3wX79XjrgdfOUiE2WSA4yJ
         chWRVB+9tEV5a71uEHUzbry631GwclaYaWaxhCboLsOcJwssrifSFo7jlyzByyYO6I11
         gas0tUAiwL1xVKBCRNFk9l9HX+ThRTUMl2JHgtJzuxAV8rkDOvnGoXF2WsESAn/ldpTL
         rHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994858; x=1798599658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=q9dTqC7ygzavA9oRr2WRU/7mACDBUJYFqCjJAh2vS2gIBBlIRpLQkLlc8/A1TdG/Za
         uoJMywhLg+s8XjilwH2jPAZe1/sct5J04AXJG6jLIJclhvMmb58H+KfqsRAmTfT+vkU9
         kLibqyAk9ZZz0wd2ewZk3Jx1unxaMALBRhGYebr1IU9K//VIxeTyvvd9R2QPsVq8cdTS
         aqv1H2Li0G5P7QsCCga6LqgMxcVlic42h0EBGB18639oo7ncBdehWyh0AINQIZTcJFYF
         oUMaHZdCi69Eo8sI9lU2ON/EfYVDr5HDch6QB86QZy1lBjYoQxltcBwKweSMqC3FjZOB
         s4Wg==
X-Forwarded-Encrypted: i=1; AL+hErEONPyxUst4DV73R7lGQIo+ceYH4r+Y9dU6sphCm2gqY+ZEW58NnOgwUvCb0FK2hvCj9Maab2I=@lists.infradead.org
X-Gm-Message-State: AB4q+uEBH9Yy/3a38NGHUN27Aswl/Jxvi6pDSN1mMMeuB2nFEqetgp/f
	NNk3As0FST+a/FJ726XK2TuW+ZbpqTT0IMOb+7o1xdISnVKE40eUucxfzmzUWIYcFg==
X-Gm-Gg: AZFdTZf3Os3Tyo12doVgAw1mRqBhw/RrBMHBjyXwdP1WCzl8fWx7xOxvYOwh0YdZlbg
	QsE+UcLEa60OWe6fSbF888B5ZV5hP29MlE8EKg4Uwbiwq+zhXyvRDwJhcwb1eewjz/912VsGufG
	yykE89f7BPWXvIIoyl/Uv8B6DzR48cLxm6biT5jhZoynKeRh69+MbFU5/Q6B8iaVy17VsHMgG44
	3ZJvZ5GjJbgLxwGJTQyhKW20mmJMmg52TdxDZmFLFc14QbBjFHeSsdngoiq5f1HisPHOn/UjOmn
	NFjsnJS8VMCMryya8zztH7VdM8y8yNuArgIRZtOLQ3u97ZUGqyOAYw75FF7ehnwuK49fPciKtB7
	LYE1JUU8QIWrZwZRZNPBen+t+UObYWqGPPMb38FPivxglb6FB9bRwrxD7dfqw4hlXOMVjbcNnRt
	4FvLPqqFOjamDOD6dxSzRA1c3N5PYmFBBRuBCeIjTfTjLh4mTRccNaqijQk3iARc/jBY8nhoQ3U
	KJ8esW/Y0XLgThmex3Usk7nJ3/osRQckhyGgjqAKkEVscp7QFBML9NX3YS78afTnZGk/rTZDauA
	dToVaz4FFaeHmtI8R6oiHwdUf6ZauAe/eqnJTrH3KwpVWc13ZJVMg0FX8QCsmYXDmOF85z0OR+X
	SqBWuP8PEWLi27hvQATb7H3E686ggsq/9lQx7jQ2ZPghb3CfXhZzuazDc3PZz+L5zGpYHCUdWyh
	Dj3Nhp3IEVSVTgd7B0Ci9zLLrTKO3SBMOwezBb8qlEG5PGwA7gQAuRgLt2QunGdGv9FuUNJV0p3
	VAzTuUU6mZbeeqpsXWhup+Tx5zvYShNhOhN4bz26JOtNP7jJhr58LEDcY4T4m7nkDa/1x53/xUD
	RaB8xDVaLTNtirf+OO/cKBL3JGxA8CpzrxcRNmaudWMY22AtBvYPTBw=
X-Received: by 2002:a17:907:948e:b0:c56:8583:6322 with SMTP id a640c23a62f3a-c59ea943240mr312991166b.39.1797994857599;
        Tue, 22 Dec 2026 19:00:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:56 -0800 (PST)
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
Subject: [PATCH ath-next v5 02/15] wifi: ath12k: only trust the RX checksum of a frame the hardware checked
Date: Wed, 23 Dec 2026 04:00:36 +0100
Message-ID: <42478acc2b02fe29e8193fbdf2f396fdf15c4109.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190059_782995_922DCA21 
X-CRM114-Status: GOOD (  13.00  )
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

ath12k sets CHECKSUM_UNNECESSARY unless the MSDU end TLV reports a checksum
error. As in ath11k, the error bits are also clear when the hardware
computed no transport checksum: for protocols other than TCP and UDP, for
IP fragments, and for headers it did not parse. The flags of a frame
reassembled from 802.11 fragments are those of its first fragment. The
stack skips its own check in all these cases.

Set CHECKSUM_UNNECESSARY only for TCP and UDP whose headers the hardware
parsed, and never for an IP fragment or a reassembled frame.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/hal.h               |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c       |  4 +++-
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 11 +++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 12 ++++++++++++
 5 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..77ed4d2b98cf6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -741,6 +741,7 @@ struct hal_rx_desc_data {
 	    is_decrypted:1,
 	    ip_csum_fail:1,
 	    l4_csum_fail:1,
+	    l4_csum_checked:1,
 	    is_first_msdu:1,
 	    is_last_msdu:1,
 	    mesh_ctrl_present:1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1c..e6590fddacc98 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -344,7 +344,9 @@ int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 static void ath12k_wifi7_dp_rx_h_csum_offload(struct sk_buff *msdu,
 					      struct hal_rx_desc_data *rx_info)
 {
-	msdu->ip_summed = (rx_info->ip_csum_fail || rx_info->l4_csum_fail) ?
+	msdu->ip_summed = (ATH12K_SKB_RXCB(msdu)->is_frag ||
+			   rx_info->ip_csum_fail || rx_info->l4_csum_fail ||
+			   !rx_info->l4_csum_checked) ?
 			   CHECKSUM_NONE : CHECKSUM_UNNECESSARY;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..10a8e3e78fdf3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -347,6 +347,16 @@ static bool ath12k_hal_rx_h_l4_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static bool ath12k_hal_rx_h_l4_csum_checked_qcc2072(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcc2072.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static bool ath12k_hal_rx_h_ip_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 {
 	return !!le32_get_bits(desc->u.qcc2072.msdu_end.info13,
@@ -421,6 +431,7 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcc2072(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcc2072(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcc2072(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcc2072(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcc2072(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcc2072(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..659d74a857648 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -872,6 +872,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_qcn9274(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcn9274_compact.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1042,6 +1053,7 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcn9274(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcn9274(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcn9274(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcn9274(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcn9274(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcn9274(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..6e103f49bb9f3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -485,6 +485,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_wcn7850(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.wcn7850.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 {
@@ -638,6 +649,7 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_wcn7850(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_wcn7850(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_wcn7850(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_wcn7850(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_wcn7850(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_wcn7850(ldesc);
 }
-- 
2.53.0


