Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED68606A691
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PlrxFzBe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Eq4Ll/uI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=; b=PlrxFzBePZP5qw
	Dg0F56wLonq6YtNK7tjHNrr5YoHYt15zoAxkjntAHeuTzV3ZxyP470KuNNCmITkJ0VqotafxN2tW6
	q9yB0zuZRMqGRupQpxr3cUrxhT1uHlajQdANK3lbWxzIdp+a8ru8+RtkEv08k4BJNN2CPamiDfbXM
	Uv86VR+umGQYunMKgZhwldhFd/40o1j2cxR+4APn3SVI6OD5f8MfqnLw7QfoxWjbH+X1zn7dRjTQM
	k8bzfrjkDfUsudvOGLGflzcRiMcOYAS3LeP5pthHN4lxfI1/ogvYG+hs6H6xUCP6/Bw8DGyPj5EU7
	omz9ktsArD9WfAc7ON8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR0-0000000DDXY-3AsP;
	Wed, 23 Dec 2026 12:27:10 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQw-0000000DDSG-43Wz
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:08 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c59a3761303so291666666b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028825; x=1798633625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=Eq4Ll/uIVbHthfuem00kLIHu/f4I3uleF/62DmAMnGeSglhZKstBT45eXYkB55VAfE
         BP+snINRckrwqat0Q+wO9u53uAXyNI8s2BOkUH6UHgxaexNB0/JKn+uYXOYM4DRd5y0O
         oL7zHpvnEMy1vajmVorjsLrZmTBAHouvdwTl9gSjhT65cuvvl1jQyblzg3S7Rvh69Jy+
         tfhojOeJ76MgGUkH66LgnAjIGigU0esH0M+Tn/ZQvUwg9cCwuKIHUpj/DjbdwdgGmY6D
         PuxaEUK8Dn+kgdopYha4bsffuqbjgoFig6FJMvn9sUNsZxgSCXbMzLRQNWIEsFM6zSx+
         yhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028825; x=1798633625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=CQZ6Vu0cr2LOs0UyOX9be9E43XSgD1+IKHg4JQT6v9iIllpuqOjkdAxZRRT4+i5sAu
         rGZT+fpj2Hu4jEaaZ4cJgJUv0NvqX2HtcHDpw3cqHKW9KH+lbbYaoXUK0bNYEpOP5pKw
         T+ILRow+WYQqqq+b53j0PPXV0+5OK67WeQtYOprUxnBxgH07586gb9C/7WFNmaz8TFF1
         dGcExNkw0YyVyfgfF6o6bkUF+T/i4P+V7/sCu+7jXKYQqoSbKctwqwRBYzipsjwX5nDH
         eCFmhnI0wLaQoUB3W2AiQKhdd6yokPmfpQ0XW8TOXNoeYKLASHyNS6hBrIFBW9BM919Y
         QopQ==
X-Forwarded-Encrypted: i=1; AL+hErFjNiQC8L461G00l4Yb9EwUFSYBe6kzvtxqdbyEahsw5NjNMy/LYlqaCu+3gP/3Z0exTyADhuQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFqU9WWG6pB+N8D1WFKAMrdqRPGvqiTJNAIe1UjzSyhqtwloBrK
	3H0isX74A4AYcoyQXD7Yp63UzySQwLArK76R/0GLs67nmsWFIlepAo/n1KTc0Ia0xA==
X-Gm-Gg: AZFdTZdI6Xq/FUnDj/TO9hYHEn0EsNxijB31qlgAfZ7H6elFvZH7Kw5ec4gwXgyfqKv
	3Y8tUCXcxCi9cggX4G7prq3igLRePYEPNJEuOTxCmGsjXwCSOQ5ci/azwcv5ExZF4WszSnV6+De
	Qnv645DYD0qqZ2gFP5eIw+63PL+JUbvm0Q6h2Rzd9KXlFPbMlS0H5mrWLkKwMU7AA/JGm/uDiF4
	dcK4NOQ9KoR5Q4Rr1Q5OVoAfwbJTAqRwlEQPkk5Ls4VWwHw7I3OsQEVSKUJpIcGeRZJqvRwO4oB
	XQyDbBVF4tFOFMxpgXNXhE42FSdwrSxdeAL4OFBoQKQRc992oIAJqvdC/pCyE9QHmy31KAqRrTB
	xNo6rex4dn8+Tn968S2J1fNfbsZEEzXHGS1qR3W7VaERuX8QBdVYJX5E7S1665cM2wKldjHwxpN
	zFlY+gl2uzt/2EnPmUE6+6bpH+1JcHWy+FGSmAXdDzH+ZJNnP7khIerujx0WOndUbr1JY4Z6ycM
	IcmNkx5Fs9QqhNnvfxKeVqFaWZInlgdwbnBnboDrAyg0qXpang0nXL/s6xA1mNjloQGZtQtOfiZ
	hq+x5C513kHp6ZFSxrAmr1Qn5GgI3q4RnZue2ZMq6MVNjfbQMTSKbExuS6ZM8TNhhnjFkswyNYu
	piOvOnERD79WWCazEBJKEoi4Xj5FkCSWEK1tXsHCw2t98fSgoog7a10aZq1TdRfV8kHJoyZ3tRx
	lnVa3hfE2q19hgMdsEpCdSN9bEMvDj2ls+C1lxicKsvYb0xI4QydD3pjpm8xb30uFdFfB7pgLVo
	CwEaL4ElKjEJcvbRLSvQn4PiyBHEtFehmVdXDdqw/DydhlazsVn7CUoEgYuxpZMRmbScE4SUyzV
	pHhtBuXdS/2Sm1w2mMducNMv1gtWWfFpkQ==
X-Received: by 2002:a17:907:60ce:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c59ea7d3b79mr377966866b.17.1798028825107;
        Wed, 23 Dec 2026 04:27:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:26:51 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042707_038228_5405352B 
X-CRM114-Status: GOOD (  12.99  )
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0


