Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC3606A683
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xKJDMB1E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=MOJc8s+H;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqzeoo1K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=; b=xKJDMB1Ebj7JUG
	VkgXvo+Kfq+MwhbwgA1VSfDfKIpWhI41ccgcduOLZZ4CR728UrGT1PtN/i1LWfXUmzQ9/mbsw81/e
	XUd4UwEFit7vpyjoBhAnP4gfo3XJoh4mEOBtKO0g3uq8EHHuyeyRpX3V/lGP94Oq+yQDnRGP750fA
	2piwxE7vMRRmUj2TBJk6NpyYvpwlhVrywpDoBJ3cH0EGkxnXtZ/tGPEe8Zr3vLzcd1k2YO779/XEF
	lUzTJyz/EiWa1jyKA5h2htZRxx5rq2mvCIRvdf55dm4I21ifNmzGmFmyNZ5PbcyrjBN85yqo+eI0J
	vZa8jGHmqqaT7oP3K8Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMy-0000000DUBa-0ig0;
	Wed, 23 Dec 2026 13:27:04 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMs-0000000DTup-27Wy
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:27:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=; b=MOJc8s+HeXtH1LcKAm5oq59DmQ
	6CCLSWhlkJBMwb+aFm+PWFK02c1tg4SuK63KbvQjItT7tpUWCLGxctj3j9E/7783nc73uzaBeOME2
	EyH5XoKZohaFomYYtHyJKlxAXr4Anmn4i2iNKwLyaHhWBlPHUbZ74FRFgb+f8o7xHh6ZeH65IueT9
	bZxR+5t0VO9npkP9Je1b7+Sqn7xcGKYBGCo4EI3jJ8EhGSQ2xCL4PauRqviUf+8tWQFDKFCjf+lg5
	OA57Fmu19BZmsikGcDzQmWtbUvZ00/B4Q48EKuwgHYmhQUovwWQis80jO/PPKgDiOIDfaHUMlWybS
	Vu0h+8Xg==;
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMo-00000008LXy-27px
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:57 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c50aaad19fbso222603166b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032413; x=1798637213; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=aqzeoo1KcA5VYCvTr8hCbBi2XfICA3W3aQinorGPltZukSzG7PuaME2bMnh16nQ3Uk
         7qRPW8GNOHKKd6D2DIOSKCSGOV0sALwO8nIKjTVv1bYe9Szzl8uvDpBG4WYke/ZGG7A+
         BIYX5sqcLcMREjcB6Y04uz6ilTJx5BE2/U7oEmaUs7p9okIvOGgHm6eZTP15KrmUDCaH
         811s002v9F/VbTAFEqEfBZYfXOM3s4UVqp4PhyEPnEj8mBr/V61SQAS1m5pZCc+01rcR
         prMTYJrxL1OaUDmGKVhrIp1AN5SQlgDGB8CU4N3aLh2V7RIHBKTprSFlmCyQA30mUGa2
         aqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032413; x=1798637213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=rFHOb+r5yjs+AqcEnJCkym+cErMGpTnr/0cBNfcW+tuD3Ba75TZU3/Wt2L9Vb7jp6C
         Eiw2Da4XTgKBT+iWfBO2TZxz7ZeGcbHOj+NO+DzDHQA8y6mTg68gpm2AMdgwlfC5ebtK
         6m8TioEl247CoR2tb1EgPXQco6ueF9BIZJ2bNMMdhn5nmWFTqFQPdcnUfRY0RPHivxG/
         EOTmnTD6LHMO85Dlybta8j1adHL32Hy85JM9qwdqDcA2n8SF4nIcB3lOgsUytxi9YXTx
         NGDT1eHIaYfNeWT1e4nNsGceBkXADXyA8Dl7NRyiRBKUwR1LHg3RYAJMyYX+Faq8ynO4
         IhCg==
X-Forwarded-Encrypted: i=1; AL+hErGHEqnF+N7Pwb8cK4gIykjG9ndltzaiEbjiy/XrFvp3EeSfByvHTvUYKs1MHmGzLxrM0b3PBcA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHUVYQy1Obucn/1iJ23Mn0m/Rhz2UPoL309zrx8bhi+xUfr55II
	IFsJPjphYW+PiZ00sqeYLdh8sY9jrJvDrHzKz5j/LE9F4jWmA+4mKBfZKZe/8/b5Hw==
X-Gm-Gg: AZFdTZfdB93HdXMrPJWKCUWKfYDEMandLbM46YEWtUHeQx23uRnrHfHfhTJ1GmkaZHl
	9yRp0gs1eKgnXzMTjE37VfyhLKTiW3947a4Xvxfioi06aOT9ivy5PzKn+oEIowFv8VEhNKhPIq/
	klv//nocLSscQom+iM1jvbTf35j5t4JgKK/Q1K9j922BTvwfzfvqRYrnV23HCTR+X6ltnjpq/B+
	rOhqjW5f2GjQEASN3kYUl3J+MOVNp+pDPb28x2RYk9pn0WN3vX+LjVnybmMNjg4U+0aeNNWXXhp
	1yH8edu68djN2BNI0FX5P0TJ5DQH1b5//UTGpga15/G5R401690sMn4N9ExYBUIsAfGepGIGfTy
	7pLTlUPQpDpyCFVXcSlq2X9VMIEUbbzuXupmJ++nXwnFB89BwiZYul5bXdnzc6poAAXuT4bdnlR
	Gf6RfYWgkmzcj6/Lx4fbujB6Q2zAhsUYzIT1AVYz1To7IR22AJXiTnUILKTsV0XpLHN0wY41C6r
	RJahblsw96B78CxjqscKvLR43E4+QSNviwAC5MtDhAQxHfkp9Zpdv5dgLTEEJ3yeskJzv5fw55t
	PFGnO//eQDmtOBXwWG5rQG8PYI8nCueJuR0kGRI9JT2UljQv9quXvm5LjIpsdH5aIYHWAv2RRaj
	6lyGCqQolJxPKaf/g8xbL1hj1cBmM7xgF3FMsPpNhvaPz0FdNnJHE/aEUXw2DQZ88ixWQ7grARD
	b4TNd/aHR4IAaMZZOnaGVAZcAhua2PneBixHwXNB2XulFjJUQrCDRVDpmz5dMaJwv16Ymj7/MTB
	Eucvyu5JADqAtvFMRqjuSemBKP+L7Tl3GGt+78RXZrGIx+LutOzaTC8m2d3luL8cKRU9TbvKbj3
	kj3GL77tTIwEkuTDe8QzESvDMZ8pjL6qRQ==
X-Received: by 2002:a17:907:d649:b0:c56:883b:26 with SMTP id a640c23a62f3a-c59ea5fda60mr348610866b.7.1798032413030;
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:52 -0800 (PST)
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
Subject: [PATCH ath-next v2 13/14] wifi: ath11k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:32 +0100
Message-ID: <8700ccff5f93c28a01543810f4cdf90c7e7e1d94.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132654_557610_C53DBD8E 
X-CRM114-Status: UNSURE (   9.42  )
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

ath11k_mac_op_remove_interface() leaves the frames of the vif on
wmi_mgmt_tx_queue, or in the hands of the work, which waits for the
conf_mutex. The work then finds that the vdev is gone and drops them, such
as the deauthentication of an AP that is taken down. To find that out it
reads the arvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 9317ed9278a8c..d714e2a82cea0 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7372,6 +7372,7 @@ static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	cancel_work_sync(&arvif->bcn_tx_work);
+	flush_work(&ar->wmi_mgmt_tx_work);
 
 	mutex_lock(&ar->conf_mutex);
 
-- 
2.53.0


