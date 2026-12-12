Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113802;
	b=sFzFPRYR5/UAc/lXE2uZE7l0yz5kQ0tQ9msv9LvXOv1jO02snoMZy6IfF0JDYoZLRSfy
	 5UBX/+FflVyCDOromr/yd4m7DTgqf6PQlcWlwbv9B50VAW8aApLKHaWH6yeNsvoliukwK
	 0t7vqEn47OCu+/qKjpv0FiIX2B53y3kN12U2p6ph/06P5FQuIUp+57QAFbyogziWbFQGM
	 jT1CMH83nzTODNKSktjmqJfFA3Sywb8vyiJa8M5/3o0vf3eo28mRM6hlSe9O8VnqsvMuA
	 kSys2wDE31x+aOKwrKKPxWhvoe6tbFDd2Gb67OAhcQAU0XzZBwHJmfk4k0ZFqe9FCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
	b=g2jMjUS2zhePC5ej9iEDbe45KIJmyaC3JnfiT0aXGfjkrEZ34KGUILObpkammUMjoUIu
	 7oRNQl6/5cR+zyxBSm4jMrm5wqE5EHoKCnDLsrvuHTAplkmp6XrMg2qayDBAZFj5K3lxX
	 E57EKEruLnWXOcWC3pUrgkrt/EXgX1r/XAW3cBylSqPSIuhN0d7QV398p1Ln28xLSw3oJ
	 Ny/CDtDUay9vh72tmlx6F52+6888pX1aFS9xk8xaypjybqV3LPK7O/H8DIksgBBogZEYV
	 xjVj/7CZ6PGz24kAds/Jr8ImiC6oxxSunq5L7IS+IhOikIydfnWo+SaxyA+oQZknvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lH/tbPGi";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B54606A31D
	for <kvmarm@lists.linux.dev>; Sat, 12 Dec 2026 22:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lH/tbPGi
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3254184eec.1
        for <kvmarm@lists.linux.dev>; Sat, 12 Dec 2026 14:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113800; x=1797718600; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=lH/tbPGiiczAKy1kEU+9c8sHOzNXLp6aSDkkxL4ub5EXesXgc/CCKmYK+1aEUeiRVf
         AqWwJdqGTJlMQ9scqAnB5HFCq85+W27C238DMFlDynW6PJjCoJHpDr6uEVny6hTrnFui
         ENsKHdE1dxWJB92P+D796u2DK5e72V5ELpgBXqKHBE2RtU+IB5qva00MmZF39vcFhBEI
         U2HsftsAOQk+POch1MW3jx0si7XwFQEijOavIpO3Oql68ThgeqA+ngkcsgw5bJp41CVG
         cFD30lsW2+MHQQiwJvaUAhVvYXKHMUHkbOcBf/JPoHs6l33j0DzvjbYwdaIJq5JtPqTr
         uSKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113800; x=1797718600;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=bNeUs7xEzfsfKXarSIRaM3wxT+1936sn6TOsov4O8B/3fWV7XC2jGbGqpr3exxOYiR
         a4Xcd8SiHINg6G81nATRvjYmsuvGoShEt/TIf4sOkr5EkzB9QcP8JHAdC2JBL8sBRmhW
         MbJ55ZLtORa8v657ER2JtMn41LzubOCA6lW/RSpOqaRguSOl03fDLSXUs4b+v7O+TDIR
         TJgCoVwMZ20kHZ9JCZs7DyWP1Kqw9L0UagoRpi15ZHJrxlCBXJFF/huAFWcOiwqwuSzG
         fpi8BS6xYHrqKfYXBDy/DC0B0exiLRYz4xDUYCsr5ACM35Rd63O9snhpeZe0g98eXX16
         zYPg==
X-Forwarded-Encrypted: i=1; AL+hErGzlAFvyeNGwYg+53WhdmDEzDBnnHNwIQwH9SPD7ZV/2fFyR5ryJF4zMuul7CoFKb1obBJogBI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHyDwsmSxYa9ERC5jHc+eHQPkokiDbUT6kLoICzOAdvf2XQb4OK
	kMozSIe81WNjQQYomadNvEMgxoV0bIJ8INT1jQkXKYcOInH12tHToJTdf0k4u61XifQIh1nJTEH
	wYEq6IN+ocz5vzisAfpMH4w==
X-Received: from dybun13.prod.google.com ([2002:a05:7300:f3cd:b0:383:9b3f:7909])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr3109680eec.10.1797113800182;
 Sat, 12 Dec 2026 14:16:40 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:36 -0800
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221636.2988785-1-nilayvaish@google.com>
Subject: [PATCH] KVM: arm64: Avoid page_mte_tagged() on hugetlb pages in MTE_COPY_TAGS
From: Nilay Vaish <nilayvaish@google.com>
To: maz@kernel.org, oupton@kernel.org, catalin.marinas@arm.com
Cc: fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, 
	suzuki.poulose@arm.com, yuzenghui@huawei.com, will@kernel.org, 
	mark.rutland@arm.com, yang@os.amperecomputing.com, david@kernel.org, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

When KVM_ARM_MTE_COPY_TAGS reads tags from the guest,
kvm_vm_ioctl_mte_copy_tags() first tests a hugetlb folio with
folio_test_hugetlb_mte_tagged() and, if the folio is not tagged, falls
through to page_mte_tagged(). That helper is not meant for hugetlb
pages and warns on them when CONFIG_DEBUG_VM is enabled. The tags
returned are still correct: the per-page flag is not set either, so
zeros are copied out.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on,virtualization=on) by reading the tags of
a memslot backed by an untagged 2 MiB hugetlb page: before the change
the warning fires; after it there is none. The tags read from tagged
and untagged hugetlb and base pages are the same before and after.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kvm/guest.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index ba4570c52a91..941d40bc20f6 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1045,9 +1045,14 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 		maddr = page_address(page);
 
 		if (!write) {
-			if ((folio_test_hugetlb(folio) &&
-			     folio_test_hugetlb_mte_tagged(folio)) ||
-			     page_mte_tagged(page))
+			bool tagged;
+
+			if (folio_test_hugetlb(folio))
+				tagged = folio_test_hugetlb_mte_tagged(folio);
+			else
+				tagged = page_mte_tagged(page);
+
+			if (tagged)
 				num_tags = mte_copy_tags_to_user(tags, maddr,
 							MTE_GRANULES_PER_PAGE);
 			else

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

