Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EEF606A688
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wWlyEXx9;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vOrzN0Ra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=; b=wWlyEXx9ph75BF
	g9fTd4Ovck9v+5he+XLzUj+K0WxERJjC1aLcCROi5g9D34gDTUJWpsIurKlnM+R2oX+UynfBlV99X
	VWhiSth2H9VQoVk7DOVuT7yTS8QmeKaMTLyukprz0dpnEXlp2DtpBO3Nyk+HODgTHfKSo07I/qi1/
	MJBm7aZCEiL+6w9F8J57WXTG7TFzvRh+fm8tKxXzF6wHdELR/sytKy0mjmCNT7hjNv8ntA6EOVCit
	uBwshKMGyPktbOGF1iCkLNIFMI/Z4GU7/RN4+7q9Yz7FcaUYaSBO3wsdBLRCoExnnkTIeLH7OkLnb
	E6+BVCN8ayaBMteEaFwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p7-0000000Bei1-1Jip;
	Tue, 22 Dec 2026 21:55:09 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p5-0000000BefS-1R2i
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:08 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1252456a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976506; x=1798581306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=;
        b=vOrzN0RaJNrUIdHF2dTZKb/AC48wF8v0guHW55egmYti7z5LRqHf/jTUZ/4bPynKdV
         sstUSX61p2e8ur8STQa6aAbwnKYLDNTHFILD2tHdp+o7IdjUrAwFRQRclqMba/kZuGlX
         napyAyn8U2TG5o4YZqelvhJYRoRif6qEJZV2qMfnm8jPnA9UKR3cK4Wxx0eAbJfl38v0
         Nq5LqXj98V/ZWmXxk2tyTfjX0QdgKqCTEro0fCcVmyJI/+nz1xC36L5ngtxEMWfsejUN
         2bITsKAfQQY+rZDnGTZFs5WtUvy5wcdh1SfNtBGSGR1ARoYtqEMUhWIW7pZvl8hMhkr8
         xf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976506; x=1798581306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xt/ldQXEJ1Il7aXbfGn8bMgDx0C9poaATzqnYxipCRU=;
        b=XvwqUmEWMQTB4lhOxgh2+8kuVpCJhlBiBDmvlnWWYpSVYoB13K8b+5z81NzRiZDI7W
         wObP8g1BXzGgkgyjfbzBib/BligyGYhEEonyGhoIlyCcVZqNkHY5d/hXgV8lWSNBiGAT
         uxNjPJy6VrJYuyzG6gh80OfsWkjGbCLOmQz4ne0Qk0m4Bz5AKGLxmuWVOcc+ShDSm6io
         pOy4Fi+FWoSdt+1ES47rlg7x5TSZhcm1Ip/pSaR9vUdjFzwp2RJWU38IEuOE9jMgKdcQ
         RCN9Z9D5igT31A3OMupep/sN7XEMYvtEFWnZjw5uPkic1MDORA94U84KkfZM/Q68Jwvf
         7kQA==
X-Gm-Message-State: AB4q+uGxUX6vV+Kcq9RjoFvIXAGsg2aGrsGL0lHhwhlmK0tPTZaZzXz8
	ex8Axf6Wzq2gY9YhcVSssw0DOf/mA5vENsmHiYIfNFH71isHkrHUqMsfAnW2vT+BuA==
X-Gm-Gg: AZFdTZdvcOwuIFrnlRS9oAQi4PQZ9CGvOgGdPPh0DBqKdAp1hsiisAKtGGEX6TCsliW
	sS/fGtj/f2un26O8ceG/NFO+Cd21OgZvOTm0mXJh7I+6gZLKTF6KhCoz3ayeIzLuIeghxZjUl24
	pV/5/PnTdtUpzSuSCZUBhH7v4yv3tKZA54AojIOEKWpGmAd4mpXyZ4WP3Zklrur72qq3Lk3fVLF
	Z6e+ndZdw03cvRREz52krOqcju2srRk8TmRhF6IEJoFPH6et4jo9i9SGsgLI5EmZpoVWTOZaWUi
	8cTLj0+jthH7JejzKTGUvx6hYHSFXud2lStjIk+I1mEEYkKEJo9fR7uIbE3KFtACqvi/s+E0aJg
	YGdXANScgfSezCfDL5oylusZJyjs4u2upXqE0kKeJ7/xosRsgBQX5CUl0Wp0DSVp3Z4Y19YVMOv
	N+x7XNPsXjEt53g7HmDWL9zXMhnv3BzMnSoQyBTNK6tywDbpfxQBEfS+xWJ6eoJDH87ZBTLVWAc
	APgm4+2sXR98sSlcuw+R2DEu3AIeafL8Jao9U6pEetIskOea5TqzRMyHRP37+hRztEY5+aVh/MH
	mJIyOhvEflLFRaxpkLZY9+pcLh/nXgGXt4DwIv1e6mRGbq9Z+bienHynZQuC/QeYfqIPhlCrYMD
	7WXEYY60Ahd3oqpSqvJ3Xnc9rdWdHsct5COMsw1aYC9xc8kvZhZBrKpFvyHfU1zCUo7QLVk+rj2
	LuvRXzBEhr4Dx7GAvHYEJrv/cnKXjOe9BvwF0lZ8xoaWlHT0Muu800dmtjNWy9ZhD+czofPVdnf
	fn9cb109ESNm4kDuiUKKnTM2TijdFrGT7KAoFlP6IymLByyUjoZ+KsuosxmtfLpf6PYkKPMDPQ5
	cCY3jh2Ao5hgIeBm+2bgrCZrvMB9jWVYh972UaM8FHOgHa6oF3yg
X-Received: by 2002:a05:6402:5110:b0:6bb:d63d:e29e with SMTP id 4fb4d7f45d1cf-6d2fcc61470mr2090902a12.5.1797976505705;
        Tue, 22 Dec 2026 13:55:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 02/15] wifi: ath11k: keep the radios when a firmware recovery fails
Date: Tue, 22 Dec 2026 22:54:44 +0100
Message-ID: <20261222215457.2646267-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135507_437330_FFDE9F26 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a firmware crash recovery ath11k_mac_allocate() keeps the registered
radios, but the error paths of ath11k_core_start() and
ath11k_core_qmi_firmware_ready() still call ath11k_mac_destroy(). A
failed recovery thus frees an ieee80211_hw that mac80211 still uses and
leaves ab->pdevs[i].ar NULL. A frame bridged to the radio then follows
the freed hw:

  Unable to handle kernel paging request at virtual address
  ffffff8316cfd480
  pc : sta_info_hash_lookup+0x4c/0xe4 [mac80211]
  Call trace:
   sta_info_hash_lookup+0x4c/0xe4 [mac80211] (P)
   sta_info_get_bss+0x1c/0x78 [mac80211]
   ieee80211_lookup_ra_sta+0x124/0x14c [mac80211]
   __ieee80211_subif_start_xmit+0xb8/0x3a0 [mac80211]
   ieee80211_subif_start_xmit+0x50/0x750 [mac80211]
   dev_hard_start_xmit+0x98/0x120

and driver removal dereferences the NULL ar:

  Unable to handle kernel access to user memory outside uaccess routines
  at virtual address 0000000000000000
  pc : ath11k_dp_rx_pdev_free+0x34/0x12c [ath11k]
  Call trace:
   ath11k_dp_rx_pdev_free+0x34/0x12c [ath11k] (P)
   ath11k_dp_pdev_free+0x4c/0x84 [ath11k]
   ath11k_core_deinit+0xdc/0x168 [ath11k]
   ath11k_ahb_remove+0x30/0x90 [ath11k_ahb]

Destroy the radios only when ATH11K_FLAG_REGISTERED is clear, as
ath11k_mac_allocate() does.

ath11k_core_pdev_create() has the same problem with the registration.
During a recovery ath11k_mac_register() and ath11k_debugfs_pdev_create()
return early, but when a later step such as ath11k_spectral_init() or
ath11k_cfr_init() fails, the error path calls ath11k_mac_unregister()
and ath11k_debugfs_pdev_destroy(). The first unregisters the radios
from mac80211 while ATH11K_FLAG_REGISTERED stays set, so driver removal
unregisters them a second time. The second removes the debugfs tree of
the device with the macN directories, while ar->debug.debugfs_pdev
keeps pointing to the removed directory; the next recovery's
ath11k_spectral_init() and ath11k_cfr_init() create their files under
it. Undo both there only when ATH11K_FLAG_REGISTERED is clear as well,
which is when this call did them.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 0366f42640a4 ("ath11k: Move mac80211 hw allocation before wmi_init command")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 767210dcfdbe8..f7afdd5e01b61 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2074,11 +2074,13 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 err_thermal_unregister:
 	ath11k_thermal_unregister(ab);
 err_mac_unregister:
-	ath11k_mac_unregister(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_unregister(ab);
 err_dp_pdev_free:
 	ath11k_dp_pdev_free(ab);
 err_pdev_debug:
-	ath11k_debugfs_pdev_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_debugfs_pdev_destroy(ab);
 
 	return ret;
 }
@@ -2232,7 +2234,8 @@ static int ath11k_core_start(struct ath11k_base *ab)
 err_reo_cleanup:
 	ath11k_dp_pdev_reo_cleanup(ab);
 err_mac_destroy:
-	ath11k_mac_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_destroy(ab);
 err_hif_stop:
 	ath11k_hif_stop(ab);
 err_wmi_detach:
@@ -2316,7 +2319,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 
 err_core_stop:
 	ath11k_core_stop(ab);
-	ath11k_mac_destroy(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_mac_destroy(ab);
 err_dp_free:
 	ath11k_dp_free(ab);
 	mutex_unlock(&ab->core_lock);
-- 
2.53.0


