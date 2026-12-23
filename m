Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB979606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/trV5e7;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=enr4v+Z6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=; b=C/trV5e70zHxKF
	JVVv+7rDfrq21XToCBI7470UOfRRjr7uyqq0X/qZ/VsYgd3gW2THvDOS/6/lpWjE0WdXyAw2b85wG
	Whg2f1ts+luRgkCVWsbCgv4rcyRAIi0FFlKyXmC6O96zstuxudltLkx//+eYMc55zKwC4qNX6GQpv
	ZCHoKOz7tp0TYPc/8G8laQ61mt9GTb7AvMt2PYHkb8nkc+8fPWm57jK5rhZ7eySPo9jeVhmjF4sKw
	ob8fYY9moU9QJDYK31iF0QOzfbYPR7wKGFu8UsSDiVpk5HYds5pVobui7lhwN53qH/a2rkxwsSOUZ
	khrJOoF9knMOX87W8klg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTn-0000000DGsM-3Fl9;
	Wed, 23 Dec 2026 12:30:04 +0000
Received: from mail-ej1-f54.google.com ([209.85.218.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTW-0000000DGj4-3pSf
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:30:02 +0000
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e3634b5so343335366b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028985; x=1798633785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=enr4v+Z6o9NHEoZ0Qe6ElIj4IlRmkRm+8W4IocoyQzjfSWYWv0DPqyuHLEH3x53e5r
         CDAUVdCj+lRVDrcLkcllLk3iDPLWzrFJEq/o/Hscl6BymAwJ9/mO5Gr28r8aWM2xTHLx
         lbHMDkG4lKhjUyLjduI+OgmGL3KXO0+IpkKXWyRjCnem+8XOchkAeyPv9NcNiQe2aTTC
         7DWbH+1aMyXrpuLIuSs528NFc5OyzACS62Fr3Laexn8J6gUM54BBmwMb5BK8eXIqEG9E
         1wqNOL0VK0RvPiXBDLAPHJd/cfN1dvEpGFu1JvdOQwNXMrO9IKnvd3MXn8kvjDQr1yCc
         Ou5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028985; x=1798633785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=VF1mmwz9huFE/2EQ8m48Xttp2arskonuWswSCSEvc41eUHmymZeiIPUgTjfips3KPf
         qVHwILAGfQ2nN+y3+/7ZSqTgbzt0lAex/JlEHM+5ywRHkz5+Wbkux0Dz8ja0cyukRsvf
         5rqfqikQZJ2epmB7ce6+xV6dlKKYM1xV/8zs8TosDnaa1KetWdd6vEAeXHWn2Tm9W3ed
         wKaOcZBG4/6p4H9bleTfvVRItYU4Xbr4WqgToXW+Hsitpv+vcBXuGMQxc1UHSNP7PbU3
         tl+PfR9Dq5hKOk8Yyt9bbq3uJa2cUDLJgBYrojMUIZSx3w2V33ZprY9ydTKdScCZwEIP
         TFzA==
X-Forwarded-Encrypted: i=1; AL+hErEwFkJnhzTrm6W3F7mjEQQwbDGXRKTXwEq2QZzNRMtwRAZ68xpd4bWjftE9g88LUwY+Ll8jJ/Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uE3kCZymOeoz2dVX9tqqgT9aQG4XEWuXSAlPzjtneFAlk+Q4fHF
	reZSpniAgLGx5Hnj65tP+no850sMYGupac4iEoJBPI4X/pCk5HFBGq+0BY046FfbtSxwWeGMfPc
	g+zgSTFWc
X-Gm-Gg: AZFdTZdFGbmA/QDwTAGAOl4IHnnGS3xIFzKgGSnvOe0p0m5MDFqgfwo4FLDVqmmhh6a
	dhLi8efkbFgyxcDHa7xylrNlgjOiyqy/kBz6yXt/hWFnuw2yOFV/fHkNExcKqZ3t7dRJJL4J9nW
	3H8gVbKzV/cWoA5f1Irw5fe0dQkJBcfdSloPlxdhbX9fUwl4/SFvpl/VCU0vv3/DYMvq7WKk4mY
	1SPgQIvDoDPHiSHtERjFczriuGiJvNWbn2Cwi6cGHkSNfzngajQjVDZsiB9QP1i1uKEdpAzFOoQ
	HEg9hTolW6FWABg9e/HnnO/71U+zVmPLYtep5wsG3Qc01o9sGojfwvDdm5GQhPHD6W8bdr7TA9f
	AMIx5ZYScXqSW42CoEV+f80mUXX2XMpB7DhGz012JgAYkSskv9Ld+logprelSKKHimXkgmmPrEk
	l0fmlgD//TT6nadwQ53J+1mGflfgYE6lfWyd6CgDGIftDUz0Nk4xdZDI0OjnrukwIi06auwH5sQ
	4JRftwPfrG/1cWjb8j6H3h8mIe3dSciQd0L3BXa+WLpnot0/IdOJ76R/m9Qrkz1ByQVA8Zfd5Zh
	owj6FmipBuXiHJy0+cNM6oveuUVnXgA6hBCpNvceityu2FCqL+tESbEFbzneXs/sfb4mqDfKxOq
	+8hZAiEvhmrti/sNp+jQWlmUOuWePOp7PODtBV5++nt6rN7VyiOwOeUtckTXI2U9uwfTBXYJhyd
	b1bz01ku3WTyJUsZC9GepuSUBhCFRsRlWeMIOlb6flNJADwZcVJe/ZvRAYZgjigPPy2/XnwuhmG
	N3y6Y317MG4TZV1WsbLwM4Bud1d7gEaKTGeVMm12kCJR/6qM5MBlwyWJjZwDFapHOe8BnfwL+Lt
	b2HtWSOHsMxCJsgUS0UqQ9ij0MWV7z/t1AONMjE2w1b25x59ulhVKvA=
X-Received: by 2002:a05:6402:450c:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6d2ff4f0375mr3428542a12.8.1798028501039;
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 1/6] wifi: ath11k: shift the receive chain mask by its own offset
Date: Wed, 23 Dec 2026 13:21:33 +0100
Message-ID: <481cac2a4af720f2fa47824c4b9876c9aa28ee8c.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042946_968000_89277A98 
X-CRM114-Status: UNSURE (   9.79  )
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

The HE receive MCS map takes the mask of the receive chains, but shifts it
by the position of the first transmit chain. The two are reported apart by
the firmware. If they differ, the map has the wrong number of spatial
streams.

Fixes: ebf82988f844 ("wifi: ath11k: generate rx and tx mcs maps for supported HE mcs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..3ce0dcf90543b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5953,7 +5953,7 @@ static void ath11k_mac_set_hemcsmap(struct ath11k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0


