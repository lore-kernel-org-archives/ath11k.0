Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65565606A6A6
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ez6LrJuT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=S2iUK9Jo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=; b=ez6LrJuT7cIGqyGLtTGQVBHwQi
	IPNDO7Fif21dQK1eeNbmbnj14ZOVqmyS8hQmODQPD3j1/1cL0pfTww6V7I8+ka39JzjUadbhyvFO7
	4t5GuEQyT9Is2RykqQ9MN63c/wBi0nweTtJorkXVeIj8UZ9Qf5aEotc+4A+laxg3mocnzg+mO+Kkf
	NR+C0DxQ73drfPPbhonqwdgAh4qljANWJHkaPJZ/qFY/pIOOZuUDAbTP5qZYOzske5Edfx6Z3GvFZ
	Czs7m081RlS9I5E61pb3CeVO7ABZzsDBj1YMHW+p+f6SJAZrXiitw+7Btm0ELVZFLurOQyQZLqLNl
	E02/IrOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YC-0000000BUN1-1KDY;
	Tue, 22 Dec 2026 20:33:36 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Y9-0000000BUJo-24F5
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 20:33:34 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c4d28f75d62so193754766b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 12:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971611; x=1798576411; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=S2iUK9JoJxrvLkUWWL7DPQFjGI9thOKFpBGLRZMluPf22ZS0ZfEFwhWW8jCneYh3Ny
         S8wJbgu2fw1BXJZr9hmIgYMg7JaLv4tQkQX4O6Co2tphobjmJwLqNKQooVS28Zl8nwkT
         zYsNR41J/DA4PODdoTQSUcdBcSlla0qyFyr1vLBRhu+GFQ3ISdew1NG1aojWNEEgXAC/
         Y8T3/lzU0pKM60cLMTVTXvD+V0POpA53QjTrRwRNvHccJxsV+B4UwrZ1mAv7c6fsOotK
         ToY2XWtT8hNQLXkNhZo6UbeN/FGtb80kzCzSFoUx/pzeansvzuVzPHyGmXeDjiBND/Vi
         qOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971611; x=1798576411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=EkLWBW7dLMyO8+bGvI1tnMQo9sfQeN4sNGveIIzGxELO/wLYJPDzj8N1OWwaK85ipW
         L7PGK00UTmq8fhV2eehtCOZ+2QF573L9h1PxEsIMYql9QB3Bbo/22ltqcUM8B5ubqzJw
         XaHOC+KTCqmV2WNgRPvnz9O7HYvTH/S9R65UeyiIoT7mLk1qateVUEDP7NC96Kq+ycpg
         uasp7zVFZqVZmea1oUpN8RURHneKcDh0jhCTTNIc+k5bEiVU+0Q99ANpyXZ0DkkW8xza
         toiUYt6n+Qi0iVsmgN8JEKXs3kjGSvCpmZyyfjGjC28Fyvd+DhawweYs0sjvnHRT17pw
         r9LQ==
X-Forwarded-Encrypted: i=1; AL+hErG8MDz3qx25HnneO3sxI/dPaywsca579zyS1ivwPZjPyG7844+yzrTXO0GaxwtkDB5X8dWSfKA=@lists.infradead.org
X-Gm-Message-State: AB4q+uETmcB/G6QuHh6/YkdazXyYbgj6AezD+g15o9W1sQ4JFHiN5E5y
	k/HimWXs8TFNEMr8PyMF9YV3QMbIBGYS0RPu4wr+cl97KEwkXS5FpayTDXvriJ74NQ==
X-Gm-Gg: AZFdTZfRQc9DE0BIeNfqcmNHRWCh/uVIj4rNbW5QSiTR9r/kJMd4RJnsyuNKCsT17gS
	VYly1iLdCf/Dc8CsMNgEGK0zDyXy9kEsz7APb/o0dXQTpUMUtCHHEtVXkQ0in1t3/IwDx97j+2S
	0hnUsOCalIvdslH+1YXFhTM5tUEcLx3L4QfiNx9UI0SwKzQkllJUZ81NF+INz8X0JZD9zXc0tQQ
	bFVxdd7z/fTgZuvVWwgRRpTrInO2vcIin+JbcFVplVEal0IgCPMNFcQ/VA2GMFT2b7ngHY6oMiF
	YwEPcrMFnA9oTHEajoDwIncdy1tX0gb0wL0TcHdHbziQowhYAv09voABv3Lkag3CWIf+RobCH2a
	SMK2OMgjgChG2MSLGfmHeq6ZzQ+Jxt7wK+rsd1U6zJJrCpzxnBB51Jei/aE6bc4fnB6UJ9ThFpt
	E2a8UpsjVFB/efFypvsu3mkYC8wH+qfadIgJjLjHFhxu85aTswykOyCnIZ/2Sxo77AkS6lvU6Iz
	bzw/ktSRS+5SR9NDuMY3yZzXnoW9pDeFP98kxuJ21tkAeRaHrv2Y+7eRxNeDzre4Lis2s4uzLSw
	w9D/O32CY68nB+h3E4VgQ45jMNw75dN+ULGh+/Ruwf/5pV/5Nne1eiC2smJL8zsMiL+RiF5GkwZ
	75A3lQoGVNLj1TN0aDe1H0y4wicINXi9V/liQ3Q5+R9jTdhoKnMYrgy7CtzdtrWoSlgAV/VvqNo
	fc2NMt+YUsZggbwIzkL+82aHyJELufG/PwGK+Mq117rx3qlHIYtRFHS0daqEtmnd8bmzI6H8EAD
	a8oNhvYteOmPGyABpdR8HRiS07rIAlivMciFim9PKWFPoEftnR2q8DfDrij4RpuoBsR69KEldVW
	cpE4afzHDy7y8HZltvqxemqZhvxwRco=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr248291966b.1.1797971611465;
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
Date: Tue, 22 Dec 2026 21:33:24 +0100
Message-ID: <20261222203328.2715260-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123333_559335_00B9A02E 
X-CRM114-Status: GOOD (  12.93  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k always takes the highest priority hardware mode the firmware
advertises. On the Zyxel NBG7815 (IPQ8074) that is DBS+SBS: three
radios, with the eight 5 GHz chains split between two radios and no
160 MHz. With the board data OpenWrt ships for it, the firmware also
advertises DBS, which gives one 5 GHz radio with all eight chains and
160 MHz, the layout Zyxel specifies for the board. ath11k has no way to
ask for it.

1/3 adds the range check on the firmware's mode IDs that ath12k has.
2/3 drops the regulatory events the firmware sends for phys outside the
selected mode; with DBS on the NBG7815 the event for phy 2 hit the
WARN_ON() in ath11k_reg_handle_chan_list() on every firmware start.
3/3 selects the mode from a table keyed by hardware revision and machine
compatible, with one entry for the NBG7815. The firmware advertises both
modes there and both run, so the list does not tell which one the board
is built for. default_dbs_hw_mode_index does not either: it is 0 there
and on an AX3600. Qualcomm's qcacld-3.0 uses it as a hardware mode ID,
and ID 0 is SINGLE, which neither firmware advertises.

Semih Baskan tested the table on an NBG7815 on OpenWrt's ath11k (Linux
6.18 with backports 7.2): two radios, the 5 GHz one with eight chains
and a 160 MHz AP. A KUnit test on ath-next that feeds
ath11k_wmi_tlv_hw_mode_caps() the NBG7815's modes (0x12) under its
machine compatible gets DBS with 3/3 and DBS+SBS without it; an
unlisted board with the same modes keeps DBS+SBS, and a board that
advertises only DBS keeps DBS.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 3/3: replace the hw_mode module parameter with a table keyed by
  hardware revision and machine compatible (Jeff Johnson); the
  Tested-by of v1 is dropped with it
- 1/3, 2/3: code unchanged, rebased onto ath-next 6c17058df513; 2/3 says
  that the events come when the firmware starts
- v1: https://lore.kernel.org/all/20261027075544.19144-1-julius@bairaktaris.de/


Julius Bairaktaris (2):
  wifi: ath11k: skip unknown hardware modes
  wifi: ath11k: select the hardware mode by machine compatible

Semih Baskan (1):
  wifi: ath11k: ignore regulatory info of phys outside the hw mode

 drivers/net/wireless/ath/ath11k/core.c | 30 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/reg.c  | 14 +++++++++++-
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 ++++++++++++++++++------
 4 files changed, 67 insertions(+), 7 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


