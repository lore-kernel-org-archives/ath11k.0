Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDCE606A327
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 15:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZt8EWpv;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ZgQJj7Og
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iY44dM5zI8wkb5iJPUFIUV71MkLpZlMd2kP3aO5cj8g=; b=LZt8EWpvGOE9Cjds2ko2pJ0O3O
	abz1XbFcTFjQbB356YPP6Xh9kAo7p3Fr+sv8PCHXkOSIZrcr22guV6tefHSsYu0VPHaK4gP2w7XSS
	E3d5HRW3JSgI7nUNXoeR5Q9OBh1wrYCLsssVFXc+K8ARjn2TKelY7CbRIBEsUZODVa/SPeKNf2bZ2
	hvVcFV03gjLDEuncQIwZUyUfCEaihrt4982+lL0RgRrcKI2S0eIg/H8w63aGYDIcubyI7aDx7bWOR
	u61Eu2MFCZDFgtWxjB425HKSYwz6U4SPthYHLWjjS7s+hgndqDTyIXuyCV+BcmnNulS7BQGeVXILX
	D/qzq8DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgV4-00000002AEP-3Pje;
	Sun, 29 Nov 2026 15:07:34 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgV1-00000002AE2-3EIc
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 15:07:33 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b88b74e54eso11609226a12.0
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 07:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1795964849; x=1796569649; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY44dM5zI8wkb5iJPUFIUV71MkLpZlMd2kP3aO5cj8g=;
        b=ZgQJj7Og83MsDf2whXXp/a+4KY7rDoIOWgd7/4QhhdqJhdJRzlkmUTCWZ1H0ghTNNO
         p5/Q/pbGeokxZtgvJp6KuR0OcOlgA1DL85lM0VydQVWhL7zpwDGeV5iGA5KOuSgHRcnB
         ThsHTEJbl8z5xwF4dENSeAW3hCZnASyN3Q7UU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964849; x=1796569649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY44dM5zI8wkb5iJPUFIUV71MkLpZlMd2kP3aO5cj8g=;
        b=jrwpPFy7T8LsPW+EGiHVTOe96CyfzFQA36BDSbDmeYlxUT28a/gdwe2Wbr/B8rXWEq
         6zDH8w6sEeNqRCF8iWrz80xyONoljBlv5as3GhAzAc42v+jdILKkO+LAxQIV8Mwg+O08
         21CzeGbK/swTrlTVHCloNzlw0RovIBub3CTpzxepmLOUU5jdVLKSZel5qHT8dth2yc7+
         QaPAhRZGVG2/UpcplzAhOW+FTWRXXK6wG797ON0Rvk3FTITOwBVmtQiD0iPIMkNOn4GK
         P/4VKm0XS2/nCPdlOGSFczpy80K3PhxsID11yC7CaF+eNynOqefNJAfQYwPf6yjpadCu
         U49A==
X-Forwarded-Encrypted: i=1; AL+hErEioZ1L7vh+huTv2qojbxBNYy81I6/e8n/6FBb9g2ThrWeC2f0R7kIKUY0/FDtGNhs9I9uhJbI=@lists.infradead.org
X-Gm-Message-State: APuU4Z//heLfF4Ox6CMEndXgKM999wiW3cw7xeiSme2N6xE0m/lDthio
	VANlHNvxMU/bkjfxxD/K6wSZUOgPPeXjDtUxxim8ycv+rIX/UA3XBBTErzF5vUxh48/ZSAfHkGO
	cJHcGxaWXYFk5
X-Gm-Gg: AZFdTZefVn3nP7YRZeCVyC0/r+r9gV/5f4aBzZB2OmBMIwO0C44gx9c+9R/5Vh74Q4P
	5vCG5GFbTcjsb9OprCUIxOix4HYiwQUjXs9T859AkE6QM1Cswqu0/M3l27oqSSJ3sFvN8izSuyx
	Lo6FlvtqvJ9pBCdA6s352d6msZKgVwV/ooL7eZfxBQNxSvOwdKKVH3+Hq1FBK7xOCEy2Kie7+jV
	L2HRVjGmwdn5ESgz//lM8ZxqlQzbB81gcRVhHmf+O9tAgUtZNyDT0oZUNrlaILwVf+amYHmdJx6
	5ZPjdhnOL2eRwmzAlX+Y0S0fK9zYqC2UlZ3uQQIFOb1Ya4eMC326za1t+/EBbExqam/pYcklsQk
	Hzd8BUUuZNShx7k9qiCSxoMMZxWcqaCFEfAvUuGFzxrU54mTtX5JKM0YZBSkGcL+w6bKcMX+ZE8
	xDch3C1W/+UwyAp7gjsdb5CIaBe88Ge6KSAXHWjLv2vprl4vSJZOdz2GJt34CHlAx59EDft6rGP
	ot/ZElY+aD37C0JyqXMBJ+r7sRiNpgN5L117iymNR5ODQXK7LmEGT65oWdgE7geyi/dIInQ4e9z
	k2bqObD/JKwLOwXAjb/JvG9SNvJYOlb+9USMNmC5RqZc+Tl4SQrYKa9MXgknM7BOk0taflnNRdQ
	wv3C/JDXIWoO1ZK77/wr8KWMyc6e6wlWyPojbFqEiXyA8S18DtcoV
X-Received: by 2002:a05:6402:1ecf:b0:6b1:a86c:7b with SMTP id 4fb4d7f45d1cf-6ba37ea0b70mr20787409a12.36.1795964849074;
        Sun, 29 Nov 2026 07:07:29 -0800 (PST)
Received: from panicking.amarulasolutions.com (mob-5-91-85-247.net.vodafone.it. [5.91.85.247])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm12774908a12.32.2026.11.29.07.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:07:28 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-amarula@amarulasolutions.com
Subject: [PATCH v2] wifi: ath11k: Prevent sending WMI commands to firmware during firmware crash
Date: Sun, 29 Nov 2026 16:07:24 +0100
Message-ID: <20261129150724.869314-1-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_070731_871292_B0446409 
X-CRM114-Status: GOOD (  14.34  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set the ATH11K_FLAG_CRASH_FLUSH and ATH11K_FLAG_RECOVERY flags when the
host driver receives the firmware crash notification from MHI. This
prevents sending WMI commands to the firmware during recovery.
We want to prevent the laptop from freezing or becoming extremely slow when
its firmware repeatedly crashes while attempting to connect to a known Wi-Fi
network. This often happens with routers that intermittently fail to reconnect
until the access point is reset. While this solution doesn't fix the underlying
router issue, it would allow the laptop to select a different Wi-Fi network and
significant performance degradation during the recovery process.

[75795.712161] ath11k_pci 0000:02:00.0: firmware crashed: MHI_CB_EE_RDDM
[75797.738073] ath11k_pci 0000:02:00.0: wmi command 262145 timeout
[75797.738090] ath11k_pci 0000:02:00.0: Failed to send WMI_PDEV_OBSS_PD_SPATIAL_REUSE_CMDID
[75797.738101] ath11k_pci 0000:02:00.0: failed to set vdev 0 OBSS PD parameters: -11
[75800.746321] ath11k_pci 0000:02:00.0: wmi command 20488 timeout
[75800.746344] ath11k_pci 0000:02:00.0: failed to send WMI_VDEV_SET_PARAM_CMDID
[75800.746358] ath11k_pci 0000:02:00.0: failed to set vdev 0 dtim policy: -11
[75803.754345] ath11k_pci 0000:02:00.0: wmi command 237571 timeout
[75803.754360] ath11k_pci 0000:02:00.0: failed to send WMI_11D_SCAN_STOP_CMDID: -11
[75803.754371] ath11k_pci 0000:02:00.0: failed to stopt 11d scan vdev 0 ret: -11
[75806.762259] ath11k_pci 0000:02:00.0: wmi command 28684 timeout
[75806.762281] ath11k_pci 0000:02:00.0: Failed to send WMI_BSS_COLOR_CHANGE_ENABLE_CMDID
[75806.762294] ath11k_pci 0000:02:00.0: failed to enable bss color change on vdev 0: -11
[75809.770916] ath11k_pci 0000:02:00.0: wmi command 172035 timeout
[75809.770930] ath11k_pci 0000:02:00.0: Failed to send WMI_OBSS_COLOR_COLLISION_DET_CONFIG_CMDID
[75809.770938] ath11k_pci 0000:02:00.0: failed to set bss color collision on vdev 0: -11
[75809.770966] wlp2s0: associated
[75809.771051] wlp2s0: deauthenticating from a0:95:7f:45:e8:47 by local choice (Reason: 3=DEAUTH_LEAVING)
[75809.782908] ieee80211 phy0: Hardware restart was requested
[75809.782932] ath11k_pci 0000:02:00.0: failed to lookup peer a0:95:7f:45:e8:47 on vdev 0
[75812.842136] ath11k_pci 0000:02:00.0: wmi command 20488 timeout
[75812.842153] ath11k_pci 0000:02:00.0: failed to send WMI_VDEV_SET_PARAM_CMDID
[75812.842164] ath11k_pci 0000:02:00.0: Failed to set CTS prot for VDEV: 0
[75815.850227] ath11k_pci 0000:02:00.0: wmi command 20488 timeout

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>

---

Changes in v2:
- Rebased on top of mainline (base-commit 4f069ab1ec243). The RDDM
  handler now serializes the UNREGISTERING check and queue_work() with
  ab->base_lock, so the CRASH_FLUSH/RECOVERY updates happen inside the
  locked section.
- No functional change.
- Link to v1: https://patchwork.amarulasolutions.com/project/linux-amarula/patch/20250612061619.22094-1-michael@amarulasolutions.com/

 drivers/net/wireless/ath/ath11k/mhi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..70680bc40fc44 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -283,8 +283,11 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 		}
 
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
+			set_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
-- 
2.53.0

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
branch: ath11k-wmi-crash-flush-mainline

