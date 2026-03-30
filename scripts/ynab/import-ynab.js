const {
  promises: { readFile },
} = require('fs');
const { v4: uuidv4 } = require('uuid');
const { initializeApp } = require('firebase/app');
const { getAuth, signInWithEmailAndPassword } = require('firebase/auth');
const { getFirestore, getDocs, collection, setDoc, doc, updateDoc, deleteDoc, writeBatch } = require('firebase/firestore/lite');

const firebaseConfig = {
  apiKey: 'AIzaSyBNQgRxDq6YM59f0LSbDmgSpGv1dXjuKkM',
  authDomain: 'pennywise-39654.firebaseapp.com',
  projectId: 'pennywise-39654',
  storageBucket: 'pennywise-39654.appspot.com',
  messagingSenderId: '1034450232305',
  appId: '1:1034450232305:web:2c3c66eb7e9c721dfc9a50',
};
const secondFirebaseConfig = {
  apiKey: "AIzaSyALw4eqJI67iyiT2Fl0pdKwos0Lx8CoRLM",
  authDomain: "pennywise-e951e.firebaseapp.com",
  projectId: "pennywise-e951e",
  storageBucket: "pennywise-e951e.appspot.com",
  messagingSenderId: "424193935860",
  appId: "1:424193935860:web:b504c4e73ae7b4daa5d1a1"
};

const budgetId = 'Mm1kjyD58NQnNzOfx460';
const inflowCategory = '02fc5abc-94b7-4b03-9077-5d153011fd3f';
const app = initializeApp(firebaseConfig, 'lance');
const db = getFirestore(app);
const auth = getAuth(app);
const secondApp = initializeApp(secondFirebaseConfig, 'rishabh');
const secondDb = getFirestore(secondApp);
const FIREBASE_EMAIL = 'rishabhkapri@gmail.com';
const FIREBASE_PASS = 'U7h%QG2$573Nj!@H';

const filePath = '/home/logan/Downloads/budget.json';
let budgetCategories = [],
  categoryGroups = [],
  budgetAccounts = [],
  budgetPayees = [],
  budgetTransactions = [],
  budgets = [];
const promises = [];

async function init() {
  try {
    // const fileBuffer = await readFile(filePath);
    // const fileData = JSON.parse(fileBuffer.toString());
    // const monthKey = '2022-0';
    await getFirestoreData();
    await addDataToSecondDb();
    // console.log(budgetTransactions.length);
    // await getAccounts(fileData.data.budget.accounts);
    // await getPayees(fileData.data.budget.payees);
    // await getCategoryGroups(fileData.data.budget.category_groups);
    // await getCategories(fileData.data.budget.categories);
    // await getMonthsData(fileData.data.budget.months);
    // await getTransactions(fileData.data.budget.transactions);
    // await updateSubTransactions(fileData.data.budget.subtransactions);

    // ONLY RUN ONCE
    // await getStartingBalanceForDate(monthKey, fileData.data.budget.transactions);

    // await Promise.all(promises);
  } catch (err) {
    console.log('Error while importing data:', err);
  }
}

async function getFirestoreData() {
  const result = await signInWithEmailAndPassword(auth, FIREBASE_EMAIL, FIREBASE_PASS);
  
  categoryGroups = (await getDocs(collection(db, 'categoryGroups'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });
  budgetCategories = (await getDocs(collection(db, 'categories'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });
  budgetAccounts = (await getDocs(collection(db, 'accounts'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });
  budgetPayees = (await getDocs(collection(db, 'payees'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });
  budgetTransactions = (await getDocs(collection(db, 'transactions'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });
  budgets = (await getDocs(collection(db, 'budgets'))).docs.map((doc) => {
    return { id: doc.id, ...doc.data() };
  });

  categoryGroups = categoryGroups.filter((group) => group.budgetId === budgetId);
  budgetCategories = budgetCategories.filter((cat) => cat.budgetId === budgetId);
}

async function addDataToSecondDb() {
  const batch = writeBatch(secondDb);
  for (const group of categoryGroups) {
    const docRef = doc(secondDb, 'categoryGroups', group.id);
    batch.set(docRef, group);
  }
  for (const cat of budgetCategories) {
    const docRef = doc(secondDb, 'categories', cat.id);
    batch.set(docRef, cat);
  }
  for (const acc of budgetAccounts) {
    const docRef = doc(secondDb, 'accounts', acc.id);
    batch.set(docRef, acc);
  }
  for (const budget of budgets) {
    const docRef = doc(secondDb, 'budgets', budget.id);
    batch.set(docRef, budget);
  }
  for (const payee of budgetPayees) {
    const docRef = doc(secondDb, 'payees', payee.id);
    batch.set(docRef, payee);
  }
  const max = budgetTransactions.length;
  for (let i = 0; i < 100; i++) {
    const randIndex = Math.floor(Math.random() * max);
    const transaction = budgetTransactions[randIndex];
    const docRef = doc(secondDb, 'transactions', transaction.id);
    batch.set(docRef, transaction);
  }
  await batch.commit();
}

async function getCategoryGroups(groups) {
  for (const group of groups) {
    if (group.name !== 'Hidden Categories') {
      const isPresent = categoryGroups.find((g) => g.id === group.id);
      if (!isPresent) {
        // process only when group with same id is not present already
        const data = {
          id: group.id,
          budgetId,
          name: group.name,
          hidden: group.hidden,
          deleted: group.deleted,
          createdAt: new Date().toISOString(),
          updatedAt: new Date().toISOString(),
        };
        const ref = doc(db, 'categoryGroups', group.id);
        await setDoc(ref, data);
      }
    }
  }
}

async function getCategories(categories) {
  for (cat of categories) {
    if (!cat.deleted) {
      const isPresent = budgetCategories.find((c) => c.id === cat.id);
      if (!isPresent) {
        const data = {
          budgetId,
          id: cat.id,
          budgeted: {},
          categoryGroupId: cat.category_group_id,
          name: cat.name,
          note: cat.note,
          createdAt: new Date().toISOString(),
          updatedAt: new Date().toISOString(),
          hidden: cat.hidden,
          deleted: false,
        };
        const ref = doc(db, 'categories', cat.id);
        await setDoc(ref, data);
      }
    }
  }
}

async function getMonthsData(months) {
  const categoryBudgeted = {};
  for (const month of months) {
    const [keyYear, keyMonth] = month.month.split('-');
    // if (keyYear >= 2022) {
    const monthKey = `${keyYear}-${keyMonth - 1}`;
    for (const cat of month.categories) {
      const isPresent = budgetCategories.find((c) => c.id === cat.id);
      if (!!isPresent) {
        if (categoryBudgeted[cat.id]) {
          categoryBudgeted[cat.id] = {
            ...categoryBudgeted[cat.id],
            [monthKey]: Number(Number(cat.budgeted / 1000).toFixed(2)),
          };
        } else {
          categoryBudgeted[cat.id] = {
            [monthKey]: Number(Number(cat.budgeted / 1000).toFixed(2)),
          };
        }
      }
    }
    // }
  }
  for (const [key, value] of Object.entries(categoryBudgeted)) {
    const ref = doc(db, 'categories', key);
    await updateDoc(ref, { budgeted: {} });
    await updateDoc(ref, { budgeted: value });
  }
}

async function getAccounts(accounts) {
  for (const acc of accounts) {
    const isPresent = budgetAccounts.find((a) => a.id === acc.id);
    if (!isPresent) {
      const data = {
        budgetId,
        id: acc.id,
        name: acc.name,
        type: acc.type === 'otherAsset' ? 'asset' : acc.type === 'otherLiability' ? 'liability' : acc.type,
        transferPayeeId: acc.transfer_payee_id,
        closed: acc.closed,
        deleted: acc.deleted,
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString(),
      };
      const ref = doc(db, 'accounts', acc.id);
      await setDoc(ref, data);
    }
  }
}

async function getPayees(payees) {
  for (const payee of payees) {
    const isPresent = budgetPayees.find((p) => p.id === payee.id);
    if (!isPresent) {
      const data = {
        budgetId,
        id: payee.id,
        name: payee.name,
        transferAccountId: payee.transfer_account_id,
        deleted: payee.deleted,
        createdAt: new Date().toISOString(),
        updatedAt: new Date().toISOString(),
      };
      const ref = doc(db, 'payees', payee.id);
      await setDoc(ref, data);
    }
  }
}

async function getTransactions(transactions) {
  for (const transaction of transactions) {
    const isPresent = budgetTransactions.find((t) => t.id === transaction.id);
    if (!!isPresent) {
      // update if present
      let amount = transaction.amount / 1000;
      if (Number.isInteger(amount)) {
        amount = amount;
      } else {
        amount = amount.toFixed(2);
      }
      const ref = doc(db, 'transactions', transaction.id);
      // await updateDoc(ref, { amount });
      // promises.push(updateDoc(ref, {
      //   amount,
      // }));
    } else {
      // add new transaction
      const date = new Date(transaction.date);
      // if (date.getFullYear() >= 2022) {
      const data = {
        budgetId,
        id: transaction.id,
        date: transaction.date,
        amount: Number(Number(transaction.amount / 1000).toFixed(2)),
        note: transaction.memo,
        categoryId: transaction.category_id,
        accountId: transaction.account_id,
        payeeId: transaction.payee_id,
        transferAccountId: transaction.transfer_account_id,
        transferTransactionId: transaction.transfer_transaction_id,
        createdAt: date.toISOString(),
        updatedAt: date.toISOString(),
        deleted: transaction.deleted,
      };
      const ref = doc(db, 'transactions', transaction.id);
      const res = await setDoc(ref, data);
      // }
    }
  }
}

function updateTransactionsDateToISO() {
  for (const transaction of budgetTransactions) {
    const dateArr = transaction.date.split('/');
    if (dateArr.length > 1) {
      const newDate = new Date(dateArr[2], dateArr[1] - 1, dateArr[0], 5, 30).toISOString().substring(0, 10);
      const ref = doc(db, 'transactions', transaction.id);
      promises.push(updateDoc(ref, { date: newDate }));
    }
  }
}

async function updateSubTransactions(subTransactions) {
  const tranSet = new Set();
  for (const sub of subTransactions) {
    const isPresent = budgetTransactions.find((t) => t.id === sub.id);
    const parentTran = budgetTransactions.find((t) => t.id === sub.transaction_id);
    console.log('isPresent', isPresent, parentTran);
    if (!isPresent && parentTran) {
      tranSet.add(sub.transaction_id);
      const date = new Date(parentTran.date);
      // if (date.getFullYear() >= 2022) {
      const newTransaction = {
        budgetId,
        id: sub.id,
        date: parentTran.date,
        amount: Number(Number(sub.amount / 1000).toFixed(2)),
        note: sub.memo,
        categoryId: sub.category_id,
        accountId: parentTran.accountId,
        payeeId: sub.payee_id,
        transferAccountId: sub.transfer_account_id,
        transferTransactionId: parentTran.transferTransactionId,
        deleted: sub.deleted,
        createdAt: date.toISOString(),
        updatedAt: date.toISOString(),
      };
      console.log(newTransaction);
      const ref = doc(db, 'transactions', sub.id);
      // await setDoc(ref, newTransaction);
      // }
    }
  }
  console.log(tranSet);
  for (const parentTran of Array.from(tranSet)) {
    const ref = doc(db, 'transactions', parentTran);
    // await deleteDoc(ref);
  }
}

/**
 * Gets the starting balance for all accounts for date
 * @param {string} monthKey
 * @param {any[]} transactions
 */
async function getStartingBalanceForDate(monthKey, transactions) {
  const [year, month] = monthKey.split('-');
  const date = new Date(year, month, 1, 5, 30);
  const isoDateString = date.toISOString().split('T')[0];
  const startingPayee = budgetPayees.find((p) => p.name === 'Starting Balance');
  for (const account of budgetAccounts) {
    const accTransactions = transactions.filter((t) => t.account_id === account.id);
    const accTranBeforeDate = accTransactions.filter((t) => new Date(t.date).getTime() < date.getTime());
    const amount = accTranBeforeDate.reduce((acc, curr) => acc + Number(Number(curr.amount / 1000).toFixed(2)), 0);
    if (amount !== 0) {
      // set category as inflow for budget accounts
      const categoryId = !account.closed && account.type !== 'asset' ? inflowCategory : null;
      const startingTransaction = {
        budgetId,
        id: uuidv4(),
        date: isoDateString,
        amount,
        note: 'Automated calculation of starting balance',
        categoryId,
        accountId: account.id,
        payeeId: startingPayee.id,
        transferAccountId: null,
        transferTransactionId: null,
        deleted: false,
        createdAt: date.toISOString(),
        updatedAt: date.toISOString(),
      };
      const ref = doc(db, 'transactions', startingTransaction.id);
      await setDoc(ref, startingTransaction);
    }
  }
}

init();
