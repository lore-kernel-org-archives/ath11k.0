Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E940F606A33A
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 01:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5HulJTl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kckzxTEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=; b=e5HulJTlVMVdyS9PBEdFuSA75l
	vCdFhH3kNeFUS4Hn6knU6SFBO2mZOkj7fFEXUto0q0Q5rVgbRpyNTURVOI9q41YAeB63Q4FseEPB4
	abaMs6Dj5EF7FS42fKvy2u4DwmwUnHjgGv4yryqyoKpmh3Lrv7hDBMkADfcoc6A6IbVcK4WB7Yfoc
	/0NrSPjvEOUZOsNnumHfXl/gZIeoRG+CM9p38RmfOqaJ/cmUChxLCXKFOqgWh+j9gcD4reG9koMcL
	VjbxfnHTFQ6FtNY6x4Lg4NY3yc8K8+jqjHNHG/lkgVDo8XPBqtOJ+HkYXgAlkDyW+eEP/9Q5F8K1u
	ubcTwM6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq2A-00000002nsL-3dAd;
	Mon, 30 Nov 2026 01:18:22 +0000
Received: from mail-vs1-xe29.google.com ([2607:f8b0:4864:20::e29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq1j-00000002nYG-2DoX
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 01:17:57 +0000
Received: by mail-vs1-xe29.google.com with SMTP id ada2fe7eead31-7cc1cf48a39so3855876137.1
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 17:17:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001472; cv=none;
        d=google.com; s=arc-20260327;
        b=pZ/jg1LaqP01S6YaDqA8+pxodTVsIBmFAK/iSTBrUxLMGY6odUZKB6MrPLlT9LPxsb
         /vq0/UziEaUTAjpB39r9ezkCmOVvOSn0gHogOLWrd+RZA5Mi9z3ls/PXpfwnxHPVbZdV
         I8FLkbbBUaC4TopYw5PsE15wK+B3WvCZoIjkL0Vd1jFud5xo2UyMCiy6Xplrq8YWEEmD
         MmalXszERgk1QribxzGHeKk91N+ihIS8oyfxU/XeJ/mOJSNOJA8gO3CrXYkjjdX8m5Ir
         /3evHlgTrPNYS2ezBZh+a/4gWS6c85QFD00wHqQjkYVffJz4GUoHsnJ40rcnDJzmB8i6
         ETxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        fh=YHifIsia0/gmx0KQIHXwevEi4rakDGuoMeRiPYLYb18=;
        b=jgc9EXur2EGQn1H+PBOB9Z5VpNXIrRvvSiXWCRGn8U3Of+L2HTiKR2ki+6dccsQteD
         x2GZfB3aIZ28Xy6/wHgFV5xXRdxA/BzOjqiEpacPq1RE0d9x4Des4swLv94ieIbLctlW
         n0iTCPAXjYvegBX0poEvS4W93Dan2wvO4NW/0zOCWE8Q3gunCWfQhp3ueFSnxjLeCya3
         WXEgY3E2+UL7c/o2tRrMwiUBJJ2thPRIWycYOU6ISyZo6kAyoNibDxtmYC9tnBvAdTvd
         snv90VbR76G2fgUJc0MXx+Pv7MTPhB+TqTdsCPo348UCc3oXL4A2ciy15tX/0fVjBm6P
         tVyA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001472; x=1796606272; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=kckzxTEIxJ2FLCHX7MZ9AhqpqmGJGIn8VTb/rpLBtmtFrn8kNNbK6UNOSOWIZ4qrBq
         ajGtYitoZFcgcz7A/FQnkpOLADfOce5CQdOMGpqLCH6ULHHpbVI6M6WSzlfB0A+ml84o
         AhBpCiNLfjs/UQLdvdQ4/1TtN0/A5MlvVV9cBcLR7+hEHZF3q8zTFEKCaQ0XoS1Wxlre
         6C3k76+1tnDw788Ba5dNCu2/Dvpf+M99q7CaN+DscTM6ybMZ27uFAAVVjBbqa2bOr4fz
         tEcssG4aB4rjt/3xRcKxZKcpHGZCeZW+i5EWYYnls0dmw1NJ1uUwa+/BipIgE2SsTJk3
         m09w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001472; x=1796606272;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=LdevFZdyp/QGJntU9SbH6J3fnqDdWGlw22RRrwnT65mG5iM5pPwLGPwa7/c9EuICU3
         hKqQ3xidrwbeavJ99xdvSawWu+wn7/m1+nvYUCUHvTfpyIt9F2sWl9PuBBrPzrV75TBX
         5UyYGBf/dQKgoqhpafAOwYb+v73QMkyvn4ik5x0sklQIbqqQ3J2QQzzu6sJXW0J0SznG
         jT06NmrlD/aGyN2FTl6kYmAKzhC43qxpZRiHSMaaUwh+KN4mOlWUwbxRBFCYOkaoF1Ww
         sdXag/C6+q6VtG3zGOHFyTZZ+hX8PWH0ein+CAP/D71gaANtj4xG0xkgZAOY5oTZgQUW
         1i7Q==
X-Forwarded-Encrypted: i=1; AL+hErFRxpY/yRzBMwKPBc2eSlnJonLxZEB6lz2E9YxjY9tuRwRlyOZGtJOocNOFWqci5Q5xNc2g/1s=@lists.infradead.org
X-Gm-Message-State: APuU4Z8j4UVSdBWZtddAwk8/FonmWy8wezyaiP7YQ7SP30QNi14t/Aa9
	N/tar4EPPUicaQCuwETzuf89HgFAk+We4imfh0lueUuCcTVBJ3+n8xZGO84iUEXhHjh6Xlaymrz
	jRvC03cR4e/zNbTH5hGJQYvrGapJ90HM=
X-Gm-Gg: AZFdTZceM/gg6S2kbqRFb+juIbzHKcEayYE1IdBw7xo9QORhBwH+l4eVjbcFTM9xMZN
	UDq3HEHBcM8IaJ6FQRC1m+9j3qTuSv2xz3OIeR/HQP0i1mLP096H/fRbtxHldDuPPxkEragarvw
	ZU55Qhtvp4amoV1xZndgYkxFcCMW+6MY4qPlZxsEV3vOPb+HMHseByUitioZob9Qaagx8MZTn8W
	9+/i+jrVFKvLBCZqdCex/cXFaS7IEMe6txKkvVHEs7VKW/cyxiViVDG6Bne83vUzEss1T2eeVnT
	dpXEn5jnD6r+yXfXFxjDYVSIuL4EOZGG0q2W8rDWhUhX055I+9N/pzd7WJ84RUTObCBEgQI/GKR
	w1dG2H4iaFkLwCujSafxptvOm9+cOGE/7uT8i6AGggeHF++AJVPHn9X6Q8/MSf1wWOifZ/5CbR9
	4ajbaXGK5giJdSQoRvlw==
X-Received: by 2002:a05:6102:3712:b0:7cc:32ce:4c51 with SMTP id
 ada2fe7eead31-7d739696e39mr16361732137.8.1796001471841; Sun, 29 Nov 2026
 17:17:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Sun, 29 Nov 2026 19:17:40 -0600
X-Gm-Features: Aa3M54pHBX-qmPVoHMrb4OvXOa9LeidpQiYQFXmaN_T11KKDMWeOGaPaW4_q2Oc
Message-ID: <CAKobHXBorjJH5n9T+Jh+5tF-fDbB-QUJ-yKRbW1AnN2znrdNOQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 4/5] wifi: ath11k: set the 6 GHz transmit power
 limits of an AP
To: me@andrei-z.com
Cc: Jeff Johnson <jjohnson@kernel.org>, s.gottschall@dd-wrt.com, 
	ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_171755_655568_B655B374 
X-CRM114-Status: UNSURE (   7.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply to <2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com>
https://patchwork.kernel.org/project/linux-wireless/patch/2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com/
(not threaded: the original is not in my mailbox)

I tested this patch alone, on top of ath11k from backports 7.2 (Linux
6.18, OpenWrt), on an Arista W-318. Its 6 GHz radio is a QCN9072 that
ath11k drives as a QCN9074, running as an AP on channel 197 at 160 MHz.

Without the patch the firmware's TX power for the AP was 0 from the
first start. With it the firmware reported a channel TX power of 40
(20 dBm), and iw 20.00 dBm, at a clean start, after "wifi up" of the
radio and after "wifi down" and "wifi up". A QCN9074 radio a few metres
away heard the BSS at -51, -51 and -52 dBm in those three states,
against -65 dBm at power 0.

Not tested: a restart after heavy traffic, and station vdevs.

Sebastian Gottschall's "wifi: ath11k: fix txpower in ap mode for 6 Ghz"
(v3, 2026-05-14) is aimed at the same fault. A related ath12k fault, 0 dBm
after a channel switch, is on the list as "[PATCH ath-next v2] wifi:
ath12k: don't zero the 6 GHz TX power on a vdev restart".

The test and this reply were written with Claude, an AI coding
assistant.

Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.9.0.1-02175-QCAHKSWPL_SILICONZ-2

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

