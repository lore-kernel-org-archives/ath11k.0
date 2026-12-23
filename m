Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBC0606CC00
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GVGXfORJ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bIWMjkFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=; b=GVGXfORJ8E0YQx
	zjFQwk44yJDkNy4d69x0/80c/19ArczOpMMb65YAFOAWa1OVbV9L/GDG4meDImG9MYDbosRmL4mX5
	dXkLZmvrC14ATdDceXt1PO8ml4B9HVa18lP/CKiLVt9sh5YdXSX74fbIxImBtZAHLtToMmKFvsCQ3
	RJqvun2QJsUg97Y3oP0qAebRa1zFQon51hg0kFVRJ88abZ7e+RAe30sVxfoqImdFfASWQk0P0uH3l
	14RkaYIjZ5FWPGnSpu7r9FdD85kuFugGzPV4TDOtuJjw3Y+7YoP8QyQCOSIvTGIjFd6sRoTmFFBfk
	Bgc+dZpURBPPb3QMbsJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM3-0000000DAAi-1Ycj;
	Wed, 23 Dec 2026 12:22:04 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLk-0000000D9EQ-3RLZ
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:00 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso2087819a12.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028503; x=1798633303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=bIWMjkFzlC48dDlROKWgoiKktja8a55wEMvfFfEgih3khJnDaoySQoZqQI6XB/xAvl
         dUt5lNd8eWk9o5edT/NkqRCX/pNS+5lYT9p4dI2qsRDFcQbsKpb64LYozEKjwhKbVFeF
         SX8+zx2IyJldYxCyQ7Zmkrk006DyhOlQwzKYBKnfhKYRwYT8XMAqVhNH9a039w6RsX9i
         eGdQSYvBK+6ReS9xrfMuEZUt7E6s/A29+xF0sg9oUO4GujLCg/0aoX+zLcxdn+6tUJ9B
         xFo/gweGuD3dM2OsqihXHBYs39cyo1FlkWK79VAszvssINzP26MWTFKgHvf9WjkLcTjp
         nVbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028503; x=1798633303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=e5r5mY9fdxjmyK6A1nvdFd44eKqOCvkO52Fm0bOCAv7TsqSIRN+AzigJl024wFAPjJ
         vSTw9A5BZUysFHusdpKUMkUCRy5YIT18HG/SSkdRefhAb8F8Z2TgNfDzzdKI1RlfkMe2
         s2tGuS6o/rjhlPV9VvpRnTj8F93L8KB27Qtk+Z2kk7alk/BwdpvUsI1O3pKjWSlvOqOp
         qu9OY4rfonHBhaH/gfiACmcUssZQzAoLKPuy7Uk1A7qqucfb64X6h9Kx25Q1i0rR0Afv
         76UaEbW+B07E/cW85eNL81axFxGc1szq9i9UTIpyhYZdu9y9AgK/vsHR05AdfKM/D56G
         JRZA==
X-Forwarded-Encrypted: i=1; AL+hErETKr1ld1pac0rclCh5FBysX55UDj+lXoS7H3IaAlDrnUS3N6htE9u4FKN3k8EPWNQjJrR1jOg=@lists.infradead.org
X-Gm-Message-State: AB4q+uHzHtmPHia5NwY99dGbqEATWAgG8Nku6nIdevVd1yyvc3Zb5BE8
	kTcTndp8z0S6P+99OYX+BeX3Y1F48cNFpEFdLAiUJTB85ORzU+qIWRLQI0kcH7I19Q==
X-Gm-Gg: AZFdTZc8GSUD5hNni5fouDlSz9kwrQUBtkHqgWylxTJFMFROeaAjEUqoF+SR8bAfXhI
	NceT92NB4G5IBtbvrm0RAKe7nj3AfaI2kQRxBjOTnwEWgEBDEzpuO48ZtUPwM2umMP/aKArewj9
	pWpTspTkXcKrUOKns4z5fQ8dPIY7uFUULTpU4NEHu7VY6HyUuCtAkE83xF4bTzvr97JfbqQFemy
	k2cRZITU4EYc6l8798tHaL3pMt5s/xZODVfqgZxef0Ugv7DHsApdQ3wjb+4J/fV0D4G6U+qPH+b
	CjHxnA7cB7RGiFiMVZWrHQHMumadtllR29ZMk5fAd4GG5R9PbkoBWxNs8G9uOAe84OudQkO6904
	mIBQ1M72HHsrq3I8bZ0GfS6cU+sRQct7+jA/V/r9z7M028EJi6QdmTutD238629crjocF8Ghw4y
	idNoqMywtagS4nZ2Tr+Se7i6YjcdQSUXZmiGIHk4dV+tcgql/o905ebAji/m0XLg+FrdC1aJNpW
	gL1X4N0Gme2pac7dSx4tfxpralXByBLjiayQzsrJ0TRAd4vKnIfuLqHdZNt1LwbO8g3ugi6bIYl
	/Fx8yQkc/qPLVjjAZVQ0n/5Px6lPGaieQq32iYzjEmIAT0tn8CRG13XF3pOGtQkMEdlYiIGncxi
	l13ks5FGg/IeN8q9Unqhln4nG2XCMhuj+PaQKqO2OTwItoO1OVg6XInezRUm7w8e1NnMIhtxxOW
	aLu8pFAZYM4Ix95oG671yNOmSrO4n98o2/8JsgjXGpRfXvphsxrsBz+jU5eueW8EX+s3A08IE0H
	0/0vpXkit9nfMa577Xa06+yDhryBLFMmn677GkjDb01F/CBI02r1HbUeWurf9YTkW/tuszqRLGd
	jxLyg9H4rp8r6WJKkRiS4D07q1dOBDoMWA==
X-Received: by 2002:a05:6402:1955:b0:6d3:f4b6:ad6b with SMTP id 4fb4d7f45d1cf-6d3f4b6b0f7mr1963340a12.31.1798028502662;
        Wed, 23 Dec 2026 04:21:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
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
Subject: [PATCH ath-next 2/6] wifi: ath12k: use the receive chains for the HE receive MCS maps
Date: Wed, 23 Dec 2026 13:21:34 +0100
Message-ID: <27cc25a9611b8d909c8a649fc1f46f5ec1cb4b73.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042144_981368_6F8760FC 
X-CRM114-Status: GOOD (  10.10  )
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

The HE receive MCS map for 160 MHz is made from the mask of the transmit
chains. After "iw phy phy0 set antenna 1 3", a radio that can use all its
chains at 160 MHz announces that it receives one spatial stream there,
although two chains listen.

The map for 80 MHz has the right mask but shifts it by the position of
the first transmit chain.

Fixes: 5ab7479a063d ("wifi: ath12k: generate rx and tx mcs maps for supported HE mcs")
Fixes: a82ce08775bc ("wifi: ath12k: add extended NSS bandwidth support for 160 MHz")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..ccc5e2d5e24a1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8991,7 +8991,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
@@ -9003,7 +9003,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < maxrxnss_160 &&
-		    (ar->cfg_tx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map_160 |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0


