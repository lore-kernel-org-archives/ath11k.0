Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E721606A683
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mvRdHwwP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PmrBgHrA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YUuHJ6EE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=; b=mvRdHwwPx87Ajo
	88CFhqf8iTjFacozG95lW46wBqsuLp2PsG/AOoUc490GU/3nDL8GsAQVqdY5zsmY5pqhZ6WGH+iUV
	0LGFH2wdX3wVSoZSlLn3MsST8+4xziNt3WJdj6iNjBYx0j4ffa49rlZF7E1yzbnztYJQLJOvsNj1F
	uqWfykG+3C32alndGBaAwCVlhj5TpxM/GcxTnTxZMy3aw4wKmG1XQbXxUnUZZfPAjFBoYlsZIipKY
	HVVnkb6+p6sZDfx89LwGABeaUQ8oCSNGeYXEBnTlbe6RhCuGVHod8dSnHCQEbki+f35XvyfxrVcj6
	c+ghaUkdPFGib9uxv0XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMN1-0000000DUKL-3GY5;
	Wed, 23 Dec 2026 13:27:07 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMz-0000000DUC8-09Uz
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:27:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=; b=PmrBgHrAqPZQ62OGk7JXIdxtmj
	aahMjGUy48QhQJ6VfPDX9CQCGUkhY4nvwUB1uDq68xNp2ITY6V5tlhIXdXZxC8+/g0gt+5Awof//k
	8Mz9nbZOIN1ODFjK071Lyw6nP2JuhMazNDND7eX6uvY2A8ZJYkch1LI/2PlQI0D0oUudNsohZXS7Y
	8Lv9tqqYa3K2X/W0MqLQHtbMBhJ9RV8GonN2kgAMRrNQYlmIFflgtiGvBQC6ha2evLefPWxO30HXS
	5vMYq6aaNSwz5A8N1hyAdA/MmNC+gRl/WwTCX5gnYDIrHnvlzJZ9PU4Nlsm6a0losr0L9yPM/WaIP
	soiL5jRA==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMq-00000008LYy-0gTK
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:27:04 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c566cf8359cso306137566b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032414; x=1798637214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=YUuHJ6EEHnbJsEftvmcFBtpk3xLqo3mRYbrw7+6RI2etLH127o3DVBGZLwqtfJppFQ
         gGcF5f9aWywSjUEPqs25N797VW2vNitIuIBiXlh3AD8Ax2Hcz8QLdsBBkcvR7clDau2J
         XYUEgTysm/E9uTpGOIUv8+e6Sbquibkp+JGQhLWP2vklBsqhNKkIc7gGHECDCNqg3v3V
         4qMlpCBS4x51mOxPGjrPmaitpCrf95U2WYERp29Jqf2gaQFER+ZSwgZTAsLri13cSxjE
         OR19cBawytJz8NT/ElCEkLNY/spDGyklKd/RaQCKTnR8LPv6JxEduvh5S8dYaxb0Fd4H
         E/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032414; x=1798637214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=StBjaWStUalQ1wE4DwWrPPpP3NDMzTwbksOlII+ltCRjiKOHv/5v/SZaap1ZgtbYEv
         UgDpq5d7KiUBQe5fiqGOoGN6b86B3ZKA+gbkath88n1pWBlbirdYDO/yQhTzpWUI93iv
         wsuNIUb2ABmPhczUHwIFnLlepLy98u2dEjDdAxGde5XsAvBs11lwk0kftylPWBoravvJ
         F6lxy8eYQJxrb4CCxo5KERvA29QP79YnlU1ughBhvt7MoqDktHzxkt3xbFhIKIU0vC+j
         uDm2lEeffJ6uYxNHYn9Sp0dxEUkmSpXpRyzP0JiuNSRa75WHQ+As0KdNMykFz0Rp4zkZ
         uV4w==
X-Forwarded-Encrypted: i=1; AL+hErGL2dcaQltj4hbLxODkH0lu4HNaZZoM8i6Ux/xSe1rZq+YcYaePBdfg8wGcPFZtQI4weB6509k=@lists.infradead.org
X-Gm-Message-State: AB4q+uGjkEp9oL3hoDFnrxAzEi1DcjjKNRXtMZLAdm5D//dqZjajw4Et
	KL6xxNlUUs4tGA9xdsHDTEhpqwphkCaqHqqLVGw7DH0J3xKuR6OaK67Qd2IPqHbDFQ==
X-Gm-Gg: AZFdTZfN7YVdMfOSnyQdCqkr/g8bTwykZbrZ+OHESCHc2B+EkfnwH6WcWwYmICwAz45
	1xGRxnSLgxUXTmzKl/qxlE50oKuostxP7dfawkeOWiIE7MZNTILVQGBxKLLuSUm0G+LpDNANG5K
	JZ5I+VRHFuSwdPUieLnQZvuLmiHI7gdx0Omn6pRM80xn+xhI7PZTmoduJpzykRUTj2Qa4DnQ5wl
	gYa+sfFHT88qejxd32VsZtgFT9zdcN8+2cURy+41ptOk8UsBAH8nQcF78U2O9z38T+yLkKMR1FP
	VR0GKFXW505/5SzVdTLK0r5hVwdL+3rsz40nIe30RdumRWtP7hwVnlyfRxkvOYElRCtZ8o4z/7/
	FcNjtWLyKzBmW/dqzY4Q+CVfq2G9dxi5SZXLYcH3rW5IM7yXeDGu+SB0Xy/cfM353pkCr5Na5nN
	08cpw2pXJJj49AAyI1qTBE+4VqLFMxoM58dnSoHENsNyx9M2wkA4e07TQVOjkCwQlxs9dVQfUKB
	ra/3FVwhQ0eJB8SUCiGXrycCcxLZUFu+eFueij6NS3JvIf9ehPdNQNU5zpxsPFa/7X8bfP0ZeK7
	jN3ok66+nNVkd/rRnxD0fVbhcPgMKmYzT47NgZpbdm3HN6YTSuF+1nSAVa4VpXodkzlsuQl7fMv
	xACLcpT1Psf4eBY/c4kj4BfSxX+QmEOeDL611aIIHarzsqFlXKns4+SKjchDZXq1k8dAADoDL09
	ZfMmSnOWiKtclW41gWI+PSEw4+bFm4v064V3/XuCjIjwm/o/o/3WaM5AU/mkOIS3kgRhRtl/OzB
	VyGHW/J9Ni96u4ADsyKYqrfpXyuhNuuxRqeR/xNIYYL087WQsAHnkINkCaYq9WmTUZhe/OhSxQW
	Zit/PQrkGsbnPlnlW2+h+C40JucyYm19Ml8=
X-Received: by 2002:a17:907:1805:b0:c55:8652:d131 with SMTP id a640c23a62f3a-c59ea7bfd06mr399704866b.10.1798032414282;
        Wed, 23 Dec 2026 05:26:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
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
Subject: [PATCH ath-next v2 14/14] wifi: ath12k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:33 +0100
Message-ID: <308ac0e6f489868bc754f4724af9e1ca8e2ac6a8.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132656_225037_F754D9D7 
X-CRM114-Status: GOOD (  10.21  )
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

The frames of a vif stay on wmi_mgmt_tx_queue when the interface is
removed. When the work runs, the link is gone and it drops them, such as
the deauthentication of an AP that is taken down. To find that out it
reads the ahvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d04cf2ab2a8f6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4420,6 +4420,7 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_flush(ath12k_ar_to_hw(ar)->wiphy, &ar->wmi_mgmt_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
-- 
2.53.0


