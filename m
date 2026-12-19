Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6219C606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 02:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJs/ptRR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pyNHcRoj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wnv6lcwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=; b=gJs/ptRRMqwYtst+ebXMnc4bxo
	mq1ouV/UbivHowFjDHzSz/NVS8wpHOXzx+ZJ6bp2KwphFgZA1PIMKemP79R6hNzLltY1/Vwpr/l3L
	F+mXUMOCBsuOpETZPmV9+MM9SfsLvnJSO3gAJY43DuXbtvTRxtyxRNxmx/uKoYfkzVyCqxIisFqDb
	VRoJeNfQvIXc4U44rjjVaB2Lzid9K5oftd8lqTeauYmEFheBtMJSOMNAGDDoUediYMvoeQq8A0QLJ
	uCvkTSIXQRfw7UkVIb28CuT/w0VlmkIxPsFojiPERpT9mQGwGnv3iiWaj7RStyeSWt84eSATOFo7Z
	ScR1kknw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejzm-00000003vNA-3tKn;
	Sat, 19 Dec 2026 02:16:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejzi-00000003vMQ-1zNB
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:26 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2BiHU217260
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jCaAEWpa9Bbb5U6+SEXtfN
	Ch35YaUQ1vepNJh69KEyE=; b=pyNHcRojSL1zeeMQ7U0X6QZASmOYiSgPtwRnyt
	CROJzT+QNqPr37f+OFkZxlD0NqwiMMI00x27h/GRHT4G3MW0lv2HWUaJGAKTpdUb
	pp5gg7Z9FtgNW0AXLUMtK8Jwqb3m8gPQbLFfPnU9hba3NLnrKuTUcUKrg+MmXNrF
	JYlyLDtwHsrtyXho3tcSIhSzA8ErJDQjk9lKDb1wHtX/lCec5W1yBD3ioE5lpWcZ
	yCsWHzAHcV+iZtqDhmK+tM3YvbTZv0vwFy7mekQzZivnRs8DJBmuDzHwVrFO4LuS
	lDA0zcgRfKdCNMtrJjJLEXAAj4ed+iHWhBhv6YnKKjXBnyng==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g086-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0329e57eeso23574145ad.3
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646580; x=1798251380; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=;
        b=Wnv6lcwN4n7yHNhZaxN6KK1qLoUXPP91KkI3CV91nCd6q0keiN2qCXp3eAbu7sNSs+
         13gStydtJvlKm/5U6Wc82RI9P58+yLvSTLYqtQ89B0LoGCGoxcZOIdA555fdnU7+Tpsl
         u/dww+XrpmaBQ7zbGcmuziIRmG4hIEJeEsdCyJxJSIu/A8WKeMF9nTH+1nZExG7duBXs
         V0LVGyp8mC9UV8HwftjcDlAePtQcxNHTgZP7M0kY35A32HtfYyxCHqpN9auCLRp4NJA4
         eYh2/XpdSuaNKq3wkPbot9CifLAecWr5DxNDQaxcESyyWi2WboOkQ1hc3IsE4qnImrZ4
         wAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646580; x=1798251380;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jCaAEWpa9Bbb5U6+SEXtfNCh35YaUQ1vepNJh69KEyE=;
        b=yVlQgBy9a4taBUcAw/+TZSf5DY3IczZ9PW7OAIIUk/ejZ/M1NyCITVEm6xewLUklMp
         59nSp5AQMcsvnxfHjZa/R5mgzElUiAeeAXTewIoTvbr4Be3susEeAsX3eF/J10zAjxfJ
         03eLBpLLqUo9AsjvKb0179sZrcB3Afr01PyyWi2Rlabi73Gr5BajM4Ahc+XPH/BV0hRH
         tGCc5L98DMAt8xgWVp489P0RSS7VXw96zyfjhTfZueKdbQjiHk5KEGSSt3M9Rw+UEpLD
         TNDVVk9GY6e5mouCS/BEF66E3OUxmtpCmFTlXAgpOEp9rxJM0P7u0aWBNzpvOKrddMt4
         FDVw==
X-Forwarded-Encrypted: i=1; AL+hErHuqy/0MKtzy7/iNrglApHi8vvYDrPoQCxE8VadEDyhr8fBy1T4/QI6G9sC/lm9ZUJ4CE+j5xo=@lists.infradead.org
X-Gm-Message-State: AB4q+uH375VsLiJAjv4RS1vmmTNFY+wnJVEEj0PUkNATjykdLprt+m5X
	KY0+2kGhDzEHDFV5aChhMPp1Ahw7o+Dkh9AJEbUMhrg25kB3fr5sIdACifK81a4iek38GKUrKmT
	/dm36gvx7x2KILn6YQu5Vn5BMWjmKchJr1slyt05yMPyWf4ODBEe8PrSTzrJRnz2N
X-Gm-Gg: AZFdTZcuWk5nSRbLDYJLQkrqW5oaG51vIGrOl4t6NIK3+9LubiMxn4qma6Z7gN02tMg
	FOlntlEyiZ58JTM7exsLok6VO6aYR0Qw8qRoXtBo30diOLnwDJk8UGi8JNFtFzAlEiUXXINsE0K
	KWefX4CpufcglxITKNHuUuYmgPvPaeh6z6pjrpoR217KB+39hWLkjqXEyzHVhblt5vk/YvnW5ub
	CvySq3MPOAZJiRrEF06e2GLgKOImucJVj51R4qXDHqyQi9QtFX6iNGOuZ4XmlfgblOjrixHJvpe
	Q/TcdKesI/mkTLO0dOZ2bXYOLqbcOWylknWWgLiylngSZJkittuzEkzlKHCAl597UJN9JI2tzjB
	pexFP2e/3Bttji3GrY/FX1q7GYgd3y5Z2h/pFn280DsjVE01N3RzktK8IV83Qe1NHrqv6sGAwME
	l4Xmv3l51jQo+0Z+t92Z4=
X-Received: by 2002:a17:902:ce09:b0:2ef:e28e:8f17 with SMTP id d9443c01a7336-2f590f2f42bmr1597625ad.49.1797646580071;
        Fri, 18 Dec 2026 18:16:20 -0800 (PST)
X-Received: by 2002:a17:902:ce09:b0:2ef:e28e:8f17 with SMTP id d9443c01a7336-2f590f2f42bmr1597315ad.49.1797646579540;
        Fri, 18 Dec 2026 18:16:19 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:18 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v7 0/8] bus: mhi: host: Add support for mhi bus bw
Date: Sat, 19 Dec 2026 07:45:56 +0530
Message-Id: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAN7oJWsC/21QS27DIBC9SsS6YxkwYGeVe0RVBXic0PoXsGmjy
 HcvdqKoUrMZ6Wneb+ZGAnqHgex3N+IxuuCGPgH1tiP2rPsTgqsTJixnMi8pB/MdrG4RCs5VlQs
 tqRYksUePjfvZnI7vdxxm84l2WuUPhsfLnCKmO410GILeIva7LUDlJYzWgQ5jB8kOIoccpKkVK
 wRVhcTDF/oe22zwp9Xzn0NBKUzBfkwura69hciAgmyYaBSrSmX4YQghu8y6tUPXZWmQte7ZhWn
 w1+0PUWztHidXz5OjWMvUqFWlSmm4em0V5VNO6V+5TPJKV1pR0VhTyBfyZVl+AYssl4yTAQAA
X-Change-ID: 20260813-bwscale-4337905a61a5
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=8941;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=NtuZgFQlRPl6hy5hGNO7QYH05/6AsfxCNLk58623PKM=;
 b=oSU7NmD2EspdSY7px7CxHenc0f65BvKD8BhhMScg34uNyNQ37r45BBX9sHhTq0UPq6tTbszPL
 ZqP02wUAmDaB5HkGF7rkLu70o3m1wmnxvUe10ibfchIInmPbK2X6lEo
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5rn9K9gwDS+Y
 OezNi0O72uPfEhTQ32eYTKwxVxrZUf60BjlUyvsAWMUO6DtIO1MeWIiufIhtIyh4cgUDjm78dyY
 tja1byrR/gKuWQpRHkXRL2YIWn3tSSkHVhMN8xrvGrqj6ONxlscfvYn0QLx/NOq084yWO0Cjrkc
 29uPC7zVUSLceZ89vqcme8Cf3nThvY+YGXXz/Zc+aYFt62eWHsafdeep04eV+yLijztll0UcZky
 qp5TvCVmC3yueJdyrZ9ZnKKbgsUn5bvkbhPuyp4ua1n7QG8wNfWMCK36DNdPytZa5++M8EpFw9E
 525p+K1mdA7qUlNKUonEASJl+1LkhmLU/BwrEz8tYBfftlPJeufp3LLob4MQucaUpnOxT2decwW
 xkZgpmP+OR/rrYoZLLkTWUHZdvmNpHdOQtdrttb7vSOutq30fbtpWZFq0MRmHlYcJUY0GJravMu
 nVaLleaNSxqQAj0yO7Q==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e8f5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=1XWaLZrsAAAA:8
 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=NufY4J3AAAAA:8
 a=JfrnYn6hAAAA:8 a=oSm90M4pHhn_kxORmmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=TPcZfFuj8SYsoCJAFAiX:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: 3hzvIZfObjvJQyxgtCbJg-txw0boEpW2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5blTkK0CEJUJ
 rq192GCxcqfDH0jAQ74UsH47EEj4Mz5OBmqCsXl88dMbG6+Z7/A0agrMCDzRunVnCvb0YeyYBR3
 m5dAXcDY4vkVAdii6vA145/W4MX/Mv4=
X-Proofpoint-ORIG-GUID: 3hzvIZfObjvJQyxgtCbJg-txw0boEpW2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181624_443392_B00BC4D5 
X-CRM114-Status: GOOD (  23.98  )
X-Spam-Score: -2.8 (--)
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

As per MHI spec sec 14, MHI supports bandwidth scaling to reduce power
consumption. MHI bandwidth scaling is advertised in devices that contain
the bandwidth scaling capability registers. If enabled, the device
aggregates bandwidth requirements and sends them to the host in the form
of an event. After the host performs the bandwidth switch, it sends an
acknowledgment by ringing a doorbell.

if the host supports bandwidth scaling events, then it must set
BW_CFG.ENABLED bit, set BW_CFG.DB_CHAN_ID to the channel ID to the
doorbell that will be used by the host to communicate the bandwidth
scaling status and BW_CFG.ER_INDEX to the index for the event ring
to which the device should send bandwidth scaling request in the
bandwidth scaling capability register.

As part of mmio init check if the bw scale capability is present or not,
if present advertise host supports bw scale by setting all the required
fields.

MHI layer will only forward the bw scaling request to the controller
driver, it is responsibility of the controller driver to do actual bw
scaling and then pass status to the MHI. MHI will response back to the
device based up on the status of the bw scale received.

The doorbell used to acknowledge bw scale requests is taken from a new
doorbell field in mhi_event_config.

Use workqueue & mutex for the bw scale events as the pci_set_target_speed()
which will called by the mhi controller driver can sleep.

This series depends on the PCI/ASPM patches[1] that are not merged yet. They
provide pci_force_enable_link_state() and the related ASPM helpers that are
used to restore ASPM after link retraining. The "Always disable ASPM when
driver requests it" patch from that series is already merged.

This series also depends on the mhi read capability patch[2], this patch
is not merged as there is no user to use it, we can apply it along with
this series.

To: Bjorn Helgaas <bhelgaas@google.com>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Jingoo Han <jingoohan1@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Krzysztof Wilczyński <kw@linux.com>
To: Rob Herring <robh@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>
To: Bartosz Golaszewski <brgl@bgdev.pl>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: mhi@lists.linux.dev
Cc: linux-wireless@vger.kernel.org
Cc: ath11k@lists.infradead.org
Cc: ath12k@lists.infradead.org
Cc: qiang.yu@oss.qualcomm.com

Link [1]: https://lore.kernel.org/all/20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org/
Link [2]: https://lore.kernel.org/all/20260411-tsc_timesync-v2-1-6f25f72987b3@oss.qualcomm.com/#t

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Changes in v7:
- Split the ASPM disable/restore around link retraining out of the OPP
  patch into its own patch, and describe it as a controller erratum
  (Bjorn)
- Fix typo in the disable_aspm_for_retrain comment (Bjorn)
- Wrap pci_lnkctl2_bus_speed() kernel-doc to 80 columns and fix the TLS
  range (Bjorn)
- ath12k: incorporate changes from Yu Zhang to enable the PCIe generation
  switching capability for WCN7850, to complete MHI bandwidth scaling
- Link to v6: https://patch.msgid.link/20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com

Changes in v6:
- Restore ASPM after link retraining with pci_force_enable_link_state(),
  as a plain enable does not re-enable states disabled by
  pci_disable_link_state() (Val)
- Include link width in the OPP lookup: key is now (per-lane rate * width,
  LNKCTL2 target link speed).
- Fix pcie_set_target_speed() using a stale list cursor as the downstream
  device when the bus has no function 0.
- Use the unlocked ASPM helpers, as callers do not hold pci_bus_sem.
- Move the BW scale doorbell into mhi_event_config and drop the
  get_misc_doorbell() callback (Mani)
- Add MHI bandwidth scaling support for ath12k (WCN7850).
- Couple of nits (Mani).
- Link to v5: https://patch.msgid.link/20260819-bwscale-v5-0-6dea79786b37@oss.qualcomm.com

Changes in v5:
- remove pre/post_link_speed_change (Bjorn)
- Use opp directly in pci directly to scale bw votes (Mani).
- Use disable aspm on link retrain field in host bridge (Mani).
- In case bw scale failure, remove workqueue etc (Mani).
- couple of nits in mhi & pci (Mani).
- Link to v4: https://lore.kernel.org/r/20250609-mhi_bw_up-v4-0-3faa8fe92b05@qti.qualcomm.com

Changes in v4:
- Remove leftover type case, change the function names to pre/post_link_speed_change(Ilpo Järvinen)
- Add check's for capability read and convert le32 to cpu (Jeffrey Hugo)
- Add macros for GENMASK & BIT() (Ilpo Järvinen)
- Link to v3: https://lore.kernel.org/r/20250519-mhi_bw_up-v3-0-3acd4a17bbb5@oss.qualcomm.com

Changes in v3:
- Move update speed logic to pwrctrl driver (Mani)
- Move pre_bus_bw & post_bus_bw to bridge as these are bridge driver specific ops,
it feels to me we need to add these in the host bridge driver similar to recently
added one reset_slot.
- Remove dwc level wrapper (Mani)
- Enable ASPM only if they are enabled already (Mani)
- Change the name of mhi_get_capability_offset to mhi_find_capability() (Bjorn)
- Fix comments in the code, subjects etc (Mani & Bjorn)
- Link to v2: https://lore.kernel.org/r/20250313-mhi_bw_up-v2-0-869ca32170bf@oss.qualcomm.com

Changes in v2:
- Update the comments.
- Split the icc bw patch as sepertate one (Bjorn)
- update the aspm disablement comment (Bjorn)
- Use FIELD_GET & FIELD_PREP instead of hard macros and couple of nits
  suggested by (Ilpo Järvinen)
- Create a new function to change lnkcntrl2speed to enum pci_bus_speed (Jeff)
- Link to v1: https://lore.kernel.org/r/20250217-mhi_bw_up-v1-0-9bad1e42bdb1@oss.qualcomm.com

---
Krishna Chaitanya Chundru (6):
      PCI/bwctrl: Set host bridge OPP around link retraining
      PCI/bwctrl: Disable ASPM around link retraining on affected host bridges
      PCI: Export pci_set_target_speed()
      PCI: Add pci_lnkctl2_bus_speed() to convert lnkctl2speed to pci_bus_speed
      bus: mhi: host: Add support for Bandwidth scale
      PCI: qcom: Enable ASPM disabling during link retraining

Miaoqing Pan (1):
      wifi: ath11k: Add support for MHI bandwidth scaling

Yu Zhang(Yuriy) (1):
      wifi: ath12k: Add support for MHI bandwidth scaling

 drivers/bus/mhi/common.h                    |  13 ++++
 drivers/bus/mhi/host/init.c                 |  90 +++++++++++++++++++++-
 drivers/bus/mhi/host/internal.h             |   7 +-
 drivers/bus/mhi/host/main.c                 | 114 +++++++++++++++++++++++++++-
 drivers/bus/mhi/host/pm.c                   |  10 ++-
 drivers/bus/mhi/host/trace.h                |   7 ++
 drivers/net/wireless/ath/ath11k/mhi.c       |  29 +++++++
 drivers/net/wireless/ath/ath12k/hw.h        |   1 +
 drivers/net/wireless/ath/ath12k/mhi.c       |  16 ++++
 drivers/net/wireless/ath/ath12k/mhi.h       |   2 +
 drivers/net/wireless/ath/ath12k/wifi7/hw.c  |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/mhi.c |  12 +++
 drivers/net/wireless/ath/ath12k/wmi.c       |   3 +
 drivers/net/wireless/ath/ath12k/wmi.h       |   1 +
 drivers/pci/controller/dwc/pcie-qcom.c      |   2 +
 drivers/pci/pci.c                           |  16 ++++
 drivers/pci/pcie/bwctrl.c                   |  66 +++++++++++++++-
 include/linux/mhi.h                         |  11 +++
 include/linux/pci.h                         |   2 +
 19 files changed, 395 insertions(+), 8 deletions(-)
---
base-commit: d270647637bdd5c3b0f1a145f17127483f075b09
change-id: 20260813-bwscale-4337905a61a5
prerequisite-message-id: 20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org
prerequisite-patch-id: 88006da4a3c4d94facb6ff3cb8e47269fb3e5636
prerequisite-patch-id: e9132f8e053568f4259ae33a5f0dfa7d14f6bb43
prerequisite-patch-id: 034cbc5c4004f7384122e454edaf10118495bb1c
prerequisite-patch-id: 3f415cab42569c0fd8d88d3de9775a57b719f82e
prerequisite-patch-id: ba94f33f11b19e08820dee482209dd1ba0d57523
prerequisite-patch-id: 060f698bfdb0e16c64735abd90e21f699f975ece
prerequisite-patch-id: 0451e6b0527b17f006d6649158abef8ae9010170
prerequisite-patch-id: c7e7e403930415790a6075778b9c4851629f54d5
prerequisite-message-id: 20260411-tsc_timesync-v2-1-6f25f72987b3@oss.qualcomm.com
prerequisite-patch-id: 898bad65110d5bb8a51ebadebc00d21b0c0eddee
prerequisite-patch-id: 927a45a5a418489c14481413149cd37840019354
prerequisite-patch-id: 927b714345dfaeecc74ab17645bd73c62a0ed51d
prerequisite-patch-id: 607cbbae4ab145955ba10db4c0eb2ec507c476c2
prerequisite-patch-id: 3eeed070306fd8e1dd9a2edc11eaa91ea3cc9115
prerequisite-patch-id: 77a89f3deee3b2a415c008fa533f3faab7e709ad

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>


