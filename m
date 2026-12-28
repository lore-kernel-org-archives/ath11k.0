Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AD7606A31F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 10:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5PG/cxp;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=StHKQVkK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=; b=B5PG/cxpDgB423Fmkl733n6GJh
	kBbZNqYsQU3lOYiv39I2gepJhgMKy0l5la8Jjs2++k4tQiuW1SgyfbLiwnOex3jEzrcfYRNF5nfA4
	UBbf2pvSHx3X/vYuL87IyPcJ3835CG6zitPcq18dGcdBdCpx3BCSwJ4gtDOP3dvhBxN1AAe/57kOk
	ML8QIYcsa+UX0BDK47AClnYL3l/7uuP8YJD9F6s8lZ15rWD/nvE/tf5vKt/rNfnAOcoIzMgKz3WuS
	1YV4yl41Ork7nsT+3Kug6DQ7BQOS7pAFvYwozydHZ4t7AuTsvb/X3qOu9ee0sTyWq/5MLoymPpJ6s
	B6q/jRuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7d6-00000001tJm-11rD;
	Mon, 28 Dec 2026 10:07:00 +0000
Received: from mail-lr2-x07.google.com ([2a00:1450:4864:38::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7d3-00000001tJT-1tq1
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 10:06:58 +0000
Received: by mail-lr2-x07.google.com with SMTP id 38308e7fff4ca-3c2b628d437so31850881fa.0
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 02:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798452415; cv=none;
        d=google.com; s=arc-20260327;
        b=RIucMerohFdlNgRpUDHh8rYvVLGXvanUxqPuY8bkvpUbYt9eZ5wpnZzDekDwebIEu+
         VAHJZPxnyi252NM+z4IYGky4MMhqCSKuBOrf/I3T4AxmD5fCw6yB9s689tjlD5WSiEdp
         mT3/wtlcOrcs4udwXAxhtC9jLc+/qEZ7grn71UE1lvxeawfFHSWR4OijJ6D/KsprgtBi
         37dnOQKVFjdnAOJTtEOny4Rb5Xq+NGNdnt94Rg70Pox2O0EJxsYgIqgCxoeEQPtxmPB7
         X1AIUOdD8e+GHO+5LZw+oIurUj2Gr4uQmlDlcVstxlpq0yWqeGqDbnEfFPXonzarVGYP
         /Wbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        fh=vX8waDX4B5YVyVVuVvaRC60UXne4RjjEb533F+RAP+Y=;
        b=bfKTeTBhqZpFEIpR89/CSdxZxz5VnUV5P1YX72AyJkCRO9Hi/uFczlMeNnWZbkmFQ4
         UkjjZemMVCtlhE6uIPngcgUqSOM4lVmcRxNv4fkQLjU6L2nPjAzK7lTobVtTjrXFfKwy
         VG9mkAYtMpT3OiGc3Tt0atS17CKF+IzAEQfZN2DkCYJubPP5ivGIZ4EWtIlf3a6ztvH7
         eQ0xKhRLUfFZH56biP2euQlKBfKjE/bykqK0aULm8i/jl+MUwXvYJkghuz3vGRp9p29p
         Sb0Jou4KkGK5dWCeFonIhEY17JA1Qt3EypUiK3G7WqGDNmbLQU2QdtGsED9Jg9boFlVA
         Q00Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798452415; x=1799057215; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=StHKQVkKveQpAqHHhv9OmySClJIhqvLss8kq2LxLD/vDgC+PeJl1Hgl6X7OeWxZ3PV
         aQwjcbZFAGFSn1OmODo/fnSP4TYKVEfjrSJ3Hl8DBDLtLol7ewobAHTg2UX8xcnKJu6w
         JVUQZp42LwafDdLLy5fTUJs9RlZZsWrUEyJMli+DTgxiysnSxMKYZGwfMEqveaKZvwae
         HACchiEWJja28px8KqOXCjCZBs7wmemnE4hPqcHbzVfwoiDHt92dnh3ixqiUkxdxXmKM
         5UoJT/oDytmFr9X1n0vLjlNViUdH3RQAHO7UvH3Hr8JKtsiKPjZdpip6VUbGVjFJ7h0s
         cHsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452415; x=1799057215;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=EOFvbK7xPLLl+E78mZ3h5ppWOmGHujruaK/88c79S+N8BO8zY5bHdZhQF84Lh4pbZO
         bWpmOYNUL4zeGFYUJzwXMamTPzSvmZQEaqGE+GRpURfAduQ9WeGSRRW8BM6oSgjvMfLM
         7jCdMBLmSfnfDRY9hXdOlWcwkhFomIzx9wXzo1vSs8doiZeTaMXHWc5fXgGWJWSX9F1j
         ZrpdVbdA8bdxV/gZX5+4PY6RxhxzhzezyyhZh6vXTpzy5bsedYxtnyF+A1yx/ODFYlwR
         zzXgd15oo27INsg81fF45s/eq9KTXiMHT4J22p48eY/ly2bmfFUkILy+SyrORCStABYq
         whvA==
X-Gm-Message-State: AB4q+uF5cgk9x9P06bz0qFBG/hLK5kVrmAC4rGrbQGHTxDbRjVrUYamu
	eGXXAZbA/VxI0kUv90rbZ9Hk+ZM7OLqLG/prBdcc/yDe+UX6UqtpI/4AIZMfPOSrbOq8fWgAI2/
	Ur/5gy8ZK3rIm07bcyJGcDlv+pjHMmO2ebi/q3588THY0UfoTz3WiHsQkaQLT
X-Gm-Gg: AZFdTZdcOVvgscWsRu87mAglf/3ZKsIWzOfDk1zXHNlse3GPY483ayaR9KIq+ejnvwN
	5saD8u5FouIaHbWf0jyq/8dd/xvaK4AOBeYyVSTHqvaQmlp9bKEBydFgF8l4FsUq8UuXVJPEUmL
	7hMFX657kIjA0yd8Ld3/6sYWhL0TsMwV5jv4dAI5FGYJeZw+YjpLw+ETM7tIKbdOiGruA80/fRq
	ZJFi8SB577cGSiKN3JK3vET8FTdiUY88JmBve8GFBmYqbAjHGoPRph3nWdEGz1m9phAJJd9gd0A
	Xl9AbgF7i6S9zkJ7KEZrmsHIoUfmbT6yqc0WLHTxmM35lKA22Cc5zRSGhOz/R2lNu7Gs1HQIsea
	0iylDu0YGvZbTJP5qR5bqEOJapJS17A81fIHbftLg9ow+NXZcv4tzKL/rA0WIzQCErslqYaSnoG
	gn8CMwUg==
X-Received: by 2002:a05:651c:1987:b0:3c4:9307:e80c with SMTP id
 38308e7fff4ca-3c49307e93amr26667651fa.18.1798452414671; Mon, 28 Dec 2026
 02:06:54 -0800 (PST)
Received: from 722389167566 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:06:53 -0500
From: pietro.terrizzi@suse.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:06:53 -0500
X-Gm-Features: Aa3M54qYUjKBrMbjIV9NUmjJkO7QzGjPqrBl4Nil5DbWczp9_P4Djd1cEIHI8UE
Message-ID: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Subject: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org, 
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_020657_525644_9813432F 
X-CRM114-Status: UNSURE (   4.24  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
linux-firmware-atheros from 20261124 to 20261224.

There is no wlan0 interface, and boot fails with an MHI timeout:
  mhi mhi0: Requested to power ON
  mhi mhi0: Power on setup success
  mhi mhi0: Wait for device to enter SBL or Mission mode
  ...
  ath11k_pci 0000:02:00.0: failed to power up mhi: -110
  ath11k_pci 0000:02:00.0: failed to start mhi: -110
  ath11k_pci 0000:02:00.0: failed to power up :-110
  ath11k_pci 0000:02:00.0: failed to create soc core: -110
  ath11k_pci 0000:02:00.0: probe with driver ath11k_pci failed with error -110

The failure occurs after about 20 seconds and is reproducible across cold boots.
A full power-off with the charger unplugged did not help.

Hardware:
  Machine: Lenovo ThinkPad P14s Gen 4
  Product: 21K6S0A00C
  BIOS: R2FET71W (1.51 )
  Wi-Fi: Qualcomm QCNFA765 Wireless Network Adapter (WCN6855 hw2.1)
  PCI: 02:00.0 Network controller [0280]: Qualcomm Technologies, Inc
QCNFA765 Wireless Network Adapter [17cb:1103] (rev 01)
  Subsystem: Lenovo Device [17aa:9309]
  Driver: ath11k_pci

Affected package/firmware:
  linux-firmware-atheros 1:20261224-2
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  3557a7dd8bc800dd844f06d7b24e31c091d9d7ea0e3bb96161adf0862a755de3

Working package/firmware:
  linux-firmware-atheros 1:20261124-1
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  e12b23ddc4b8d2d2a10a651a5d6fdcd00f60fcae884d2cf5dad17627211fcdfd

With 20261124-1, the same machine boots normally and reports:
  chip_id 0x12 chip_family 0xb board_id 0xff soc_id 0x400c1211
  fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34
  fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

The only relevant firmware change between the two packages is
ath11k/WCN6855/hw2.0/amss.bin (used by hw2.1 through the amss.bin
symlink). board-2.bin and m3.bin for WCN6855 are identical.

I compared the two AMSS builds:
- 3.6510.41 is eval_v2_TOQ/HASTINGSPRIME_V2/QURT 03.01.27.06.00.00.08
- 3.6510.45 is eval_v1_TOQ/HASTINGSPRIME/QURT 03.01.27.06.00.00.03.

The regression is not kernel-specific: I reproduced the same -110
failure with linux-cachyos 7.4.0-6 and with kernel 6.18.69.
Downgrading only linux-firmware-atheros to 1:20261124-1 immediately
restores Wi-Fi.

I found similar reports from other ThinkPad models with the same
QCNFA765 17cb:1103 / subsystem 17aa:9309:
-  https://lore.kernel.org/ath11k/5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=@proton.me/
- https://lore.kernel.org/ath11k/my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh/

This appears to be a regression from commit
d2f64dafe28f275d763e086463968ca9ee4b05c7 ("ath11k: WCN6855 hw2.0:
update to WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45"),
which updated the generic hw2.0 firmware to 3.6510.45.

Workaround: keep linux-firmware-atheros pinned to 1:20261124-1.

Happy to test a candidate firmware if it helps.

Thanks,
Pietro
--
Pietro Terrizzi
Platform Engineer

Contact me:
pietro.terrizzi@suse.com
+34 678 18 27 77

SUSE
www.suse.com

