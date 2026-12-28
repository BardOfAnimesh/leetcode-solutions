# ======================================
# LeetCode Problem: recover binary search tree
# Language: python
# Link: https://leetcode.com/problems/recover-binary-search-tree/
# Synced by: LinkCode
# Date: 12/28/2026, 8:30:06 PM
# ======================================


# Definition for a binary tree node.
# class TreeNode(object):
#     def __init__(self, val=0, left=None, right=None):
#         self.val = val
#         self.left = left
#         self.right = right
class Solution(object):
    def recoverTree(self, root):
        """
        :type root: Optional[TreeNode]
        :rtype: None Do not return anything, modify root in-place instead.
        """
        self.prev = None
        self.first = None
        self.second = None

        def inorder(node):
            if not node:
                return
                
            inorder(node.left)
            if self.prev and self.prev.val > node.val:
                if not self.first:
                    self.first=self.prev
                
                self.second=node

            self.prev=node
            inorder(node.right)

        inorder(root)

        temp=self.first.val
        self.first.val=self.second.val
        self.second.val=temp