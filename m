Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDD3606A6BE
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=idGywCyZ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G75W2CwR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DGxwbACC2S+cvgCclWBr5SLPCTqKSLf20knmGk5bL60=; b=idGywCyZZaefnW
	wA7RDoOmPKMFgjXjlyae+jemNzKH8R6SbwBVj9w1W35tDlyb0fnVHl2enOF5LzJKomUVViTm300Ks
	98raxpS9mGBHUkjLoyYpcgJXk3xsCI948VPvvF+Xnm0+Ctne2+Rnx3WZNRr905qdVUXEG2f7Il99n
	Ff4yUtEQxYzYLHJ/JeCz/GGojcDSXa3l7VedlxmfDyWzlFSK0sMCD7Ai/OG277QgzxDXOvnyIDf11
	VyRva1nqcrdpEcxdcAP9v8eylRk7lqqvcltZiGiYmBXONmOrIBM9h6r6NZpSrD5Na9Uztom9d5lRP
	z9oUznyY98yfMj/ZuhoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLb-00000003lOx-14ep;
	Sun, 06 Dec 2026 16:44:23 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLX-00000003lK2-4AHU
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:21 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3474662a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575458; x=1797180258; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGxwbACC2S+cvgCclWBr5SLPCTqKSLf20knmGk5bL60=;
        b=G75W2CwR7XYFwGO+3P5uGWU0TeiL9ObrlHdjVBjINRbQLyU5KS0ijR6rUZ3wG+MwLV
         MWNwR/aUtkptwdyPE3MSEcC6T+qGMi6dB0tzLaf0IWKyP0y/RDAyXoEz6rxZBSpYffZ+
         yZDIxOPvdFb5MHogNI29KpDWmErNRY3ZQsUl9vcz+yqOT0Xo82xJLuzqtHodxs0buq+y
         NJnwzBz2HFpxs910Any2ErrhnqY0oGChEkj0WL/JCO854tYFrNSxy9HI2uAZ4EQ7phRK
         kJkxH6dc2vdFuKcUiLhVspcb70VBX2t/ZocCtb48IvXY+PtpTo07cENxLdcB/beUvVAA
         Lm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575458; x=1797180258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGxwbACC2S+cvgCclWBr5SLPCTqKSLf20knmGk5bL60=;
        b=h+o7WZnayLmgNw1aQQw9OQ4Zgo8xEwOORaMIQalNge9zdvMnyy8mMK0AveHevdxzPH
         db8JUw8gFQih+cb+bNaVMzMExr59+vAjhFKa5jNawvWcxy+bHqlbEiMz8rXxgXZQ1/sE
         tibvLbH2VY/x9oU469x9jTT2tyj3EAXt/6mlHiG5uoZV555d6vKQuFhzXaEzEyIY+wHF
         rU1cG+BmP8uH8nWEJGzu+XfLFTP0foRkodxVkP/r4CTdiD5gNWuknZxEB/T8rvoYPin7
         sgLLBB3DpjYOaMR7TVc0yNjVAiCXjYiTlszEjc5A7u30LnRpwrO3/3JcbQ81dTCWE/zK
         mYkQ==
X-Forwarded-Encrypted: i=1; AL+hErFTgGeVNszxWkKG12uF3F4vMrI3i8yoccd6Q3rqeUQQits1IQJ+dwaEkRHJVQCXVD7N79rAB5w=@lists.infradead.org
X-Gm-Message-State: AB4q+uGTXXet4k/HjqiqnBUWjqm/2YgX08CI5p5/vJ53u/7Xy0cGxjAi
	B7K2K/dBAAaxx0/W56J2eQjWUmc0LwKmMs7esYcPaf3P/OBaXbbtFHlV26BbbMCW8Q==
X-Gm-Gg: AZFdTZfRAXOMeZDt78Xl1Gb0+2tpZQMlLOG6FXsySUuFom9dE17RlUW1KisXJ0lJv4U
	GMRo72/z1CfiFkpxhAo50wLcfPdn+wHIIaJIB0IqZ4lypb332DrFsoy45Ko/HvFmNuoqCnzoVdR
	zigZdbEzfiLqbED/eG1nO3no36lye+zaw+A1uQx59LiJqBLmmq9oMw2cYCMOaiGatxqcmqr4eUZ
	yR67CGPp5+6EQBOPlLm1aBv1EIngQN5JVxUgwaJHC4Jpu9C3GKF3Ln3DAlxBGS2I6Sr5etlOStO
	YmFWyQi0quZfO/TDRX7FXieh9zrQnpN3v9IyUFO5lO2Tb+qhwzXq8NstOvOeZgx48xgD0vc36xW
	9QSTfPDzyJMAFVagQCML8jH3SeFqExkyyYFlgpTeCrdX+4qWsqNgMfox2ICZcIjlmL6HAFqWdSs
	3gSXM9khv8fIzgod68c76Gq+wDlEHXcBzmclwRMFkaKAtqfOPTY+UTmQ6nGjISDFblq25ftk3td
	+uB2ZTLAwlgTWFZ1KcVpH79iPx3MGFgxGmGYqplPep5unp+kXyJdEYqXFXMvbV9k4kxcHOWNhlH
	I+nWR4kQJsFXhiPGC/L/2TChc90cxEVBPzPZWfi6locITp56+zpa2e4JuhbA1JoJ2ossDismGRl
	LgP2kvvcxtH/iB9nf/mdW8V/uqJmPy5Jj/UywrgE9rVhoiwcK47GuHSPWS5U4YCU9oy9Ehj+O/C
	UzY7O1cHRaBd1lKgjW+RLxMUo49rtQmyjkfjl5z0kwaU3a59LPV7gLidkshWMh6btzsxZB4v02I
	I3GaVki+ha+bDr+NBUhAwKMu5l04EZn8zv22ZaaFv3d43tM4iKuH4XGPeMLbl2uaXWdnz4j6FFg
	sywmqUCdu/7igxoCvwoHG9zEG4aVt14VTojotKP9n37AA4GiwTuJ3gKShP4rppFy
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6bcc0bf952amr3856643a12.6.1796575457775;
        Sun, 06 Dec 2026 08:44:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:16 -0800 (PST)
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
Subject: [PATCH ath-next v4 02/14] wifi: ath12k: only trust the RX checksum of a frame the hardware checked
Date: Sun,  6 Dec 2026 17:44:00 +0100
Message-ID: <20261206164412.2654357-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084420_088987_78C58A97 
X-CRM114-Status: GOOD (  14.58  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_wifi7_dp_rx_h_csum_offload() marks every received MSDU
CHECKSUM_UNNECESSARY unless the MSDU end TLV reports an IP or TCP/UDP
checksum failure. Those bits report a checksum the hardware computed
and found wrong, so both are also clear for a frame whose transport
checksum it never computed: any protocol other than TCP and UDP, such
as ICMP, ICMPv6 or GRE, a TCP or UDP frame whose headers it did not
parse, and an IP fragment, which carries only part of the datagram its
checksum covers. A frame that ath12k_wifi7_dp_rx_h_defrag() reassembles
from 802.11 fragments keeps the descriptor of its first fragment, of
which only the MSDU length is rewritten, so its flags say nothing about
the payload of the later fragments. icmp_rcv() then takes the checksum
as verified, and a UDP datagram whose IP fragments all carry
CHECKSUM_UNNECESSARY keeps it after reassembly.

ath11k has the same check. Extract the protocol, fragment and
header-parsed flags of the MSDU end TLV with the other descriptor
fields on each chip, from the last buffer of the MSDU like the other
MSDU end fields, and mark a frame CHECKSUM_UNNECESSARY only when it is
TCP or UDP, not a fragment, its IP and TCP/UDP headers were parsed, and
it was not reassembled from 802.11 fragments. Unlike ath11k, ath12k
needs no case for a raw A-MSDU: nothing in the driver sets
ATH12K_FLAG_RAW_MODE.

Found by an LLM review (Claude) of the code.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/hal.h               |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c       | 11 ++++++++++-
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 11 +++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 12 ++++++++++++
 5 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index b30a8039b2eca..0fba8dbbf7b1d 100644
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
index 473887ed4bb1c..fa591a03ecefb 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -344,7 +344,16 @@ int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 static void ath12k_wifi7_dp_rx_h_csum_offload(struct sk_buff *msdu,
 					      struct hal_rx_desc_data *rx_info)
 {
-	msdu->ip_summed = (rx_info->ip_csum_fail || rx_info->l4_csum_fail) ?
+	/*
+	 * The failure bits only report a checksum the hardware computed, so
+	 * they are also clear for a frame it did not check: anything but a
+	 * TCP or UDP frame whose headers it parsed, and an IP fragment. A
+	 * frame reassembled from 802.11 fragments keeps the descriptor of its
+	 * first fragment, which does not describe the later ones.
+	 */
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


